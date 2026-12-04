Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38975606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HDXg3sJr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ul94thqG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=; b=HDXg3sJry63rhM
	Dk1XYARuv3amMXo4vkEJTp8xL90enj67R7BeQDexyMv79Q696d4y9AS8hXQ9vEe6I1rwf/lzQ+5EF
	ho8rhONmZbQ12wh2fa568oZpVS1eHt2YkyuAxUVjUJUxNQjbsTIN/9siSY4F5oFAK7nenlqdORCUT
	CkeQ/TSjFQLv3Yato88THSJcqgzN0yNWXEydL5yaJAo2CLV3shc0cS7YVMteluvjvmz/aLDjJ0Lob
	iG0SbtZUo8dFCsOW0GyK+6Kn7EU/omqpwwVFMMf33/30JqpfLi40IOP+38F2pgjIQOTF/xIQzeIRk
	dNz3VDhES+c/WMnIYc1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQlb-000000000ag-1u3j;
	Fri, 04 Dec 2026 10:43:52 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQlZ-000000000ZG-01S7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:43:50 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso372925a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381028; x=1796985828; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
        b=Ul94thqGVJ8NAn95pVfdj62BMlhRkdy0NB+AF1kUW9/yq5cpDgDptoeGWMKcnTd21f
         vGbi8aiFot4rahMJ9I37EctQSCcxsL3ctj6FuZkmklqbTzMIrOjwbRmRk/fyfYCipKsK
         gZSxwN8hn3mfB5QifaOA2M9ZpDYcxdCNoyyDo3WIAFnmKu0T+mueGnXcAAOdx0EXXES4
         tSMsdeYHmT8Ay73aZgzLluVMs4r9HsDH0qECFSVE3jtzWwirXlNs/BAl6saINE02mz2a
         8tUQFgIeFHSXBG3fp0eVa+AZHP9OXKnQRnmIkM5Doc2Y92qyl9Q+apuDB7Vom1t3hu+8
         KYuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381028; x=1796985828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
        b=Z351g0y41Amq5rEbHh6eVqPlsVyztfzh1rksqt7/3VbT5tRS/ni16Vz3QZe1Tfp48v
         T3xUj7s4d0OV6y4r9ECSqejWkjkxlJ7ViiLwxoZDDCDFaInKJhXICnq4TuhYZWwNlFeu
         YLUe1DIdiRd3W4obs7CRlk+lNQglE/b7q7BneLAiOei2NNhrf88yTyNEQS6AZrqP7pRd
         qgczXfIFkpGMBVgoeCgh+kWFm/pP3EwTCloqsva2BXgyBWsCTXiU01j52qpAQuPQYZS1
         WlucFnDKei8Q1BQh2vA7WF1FE8vW4eP8/Ih6rGMJa4bDy8Xr6Yf/MygSUZEyMIVP+IkZ
         oZBg==
X-Forwarded-Encrypted: i=1; AL+hErFhdVm8R7pTWFjjZhbpDbqn+rBQpaig5NVyJOmJOPe65NJd8roO7YE+49PxGW+S+4jG1JN2NXlMDvTHfH4ukK2D@lists.infradead.org
X-Gm-Message-State: APuU4Z/5kqFiTMCmMkNcMZV0pzrf6g/hfuXQUvmG6Bg/CqrAzy9PlbaL
	H+nteuYTHwiaYqZRWrev0JlL9iaFpsQQvoxfIZ7X7cY9FuBOFw4sCIEa
X-Gm-Gg: AZFdTZeYAkJ+dvqH5qPmBOgBxCEeedrLqMiSm7o8a/Ujy4WOP53OlfrtbgyEvVar1qG
	kLdhVYvhdSR81VOHE1Y2ROSZ/ivUsXpj6CQprg1S489j3oQuckFRk7yJeSVxtUir94I4CsbLbDd
	1U2YWd0QyUzGjwP3kbzJfTKG2uz6K9rxH+0fi1OJAwucM0KUUx9ACxk8Uoi0cwcRXUsPKSbmUMQ
	wgu7EHL1FDOapDYKQoqbH50k3Wt5APHqS1UIkhQw3rKxfdedpEdHLkQKB2PAvMQUofVbAnuv5nM
	o3RQkvzpxsvb0tB0seexQexmOLZkNp5iKc164ghoruBoDO6fupeIx1EwfgA+OtJdal0gQ9UBjX6
	31nuPwQOFzuXOAxe++Ovr4znX2/DQxRjKLSxLzHBCaqaCNV8xu7Jau4mNcAFxfEAzV+ObNvLzht
	tHpUoSgZRgukpsW1T00/LfTHrifeVXgOeTJkXGgFa7UD3GXRAm1OiUM4xFrF6PkvFhvzhgi7eTK
	XPpW3z/jIFUaDkp6nVyB7L68bFoVaWk5LGo64kNxIl5UBOTcwV+j4IXJZ5Ue34rBZFbu14N
X-Received: by 2002:a05:6a20:9f47:b0:3fa:c1f3:5406 with SMTP id adf61e73a8af0-4156124503bmr1702094637.12.1796381028029;
        Fri, 04 Dec 2026 02:43:48 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:47 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 2/5] thermal/drivers/sun8i: replace devm_reset_control_get to devm_reset_control_get_shared_deasserted
Date: Fri,  4 Dec 2026 18:43:03 +0800
Message-ID: <6316a1dcfe32a07fc7e1ef982f65af69d1742dc0.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_024349_050886_75DA33F0 
X-CRM114-Status: GOOD (  11.59  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A523 processor has two temperature controllers, but they share a
common reset line. Make it shared with the shared variant of
devm_reset_control_get(), and also simplify the driver by switching to
devm_reset_control_get_shared_deasserted().

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
---
 drivers/thermal/sun8i_thermal.c | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/drivers/thermal/sun8i_thermal.c b/drivers/thermal/sun8i_thermal.c
index b3f551e02..b11aab0ff 100644
--- a/drivers/thermal/sun8i_thermal.c
+++ b/drivers/thermal/sun8i_thermal.c
@@ -341,11 +341,6 @@ static int sun8i_ths_calibrate(struct ths_device *tmdev)
 	return ret;
 }
 
-static void sun8i_ths_reset_control_assert(void *data)
-{
-	reset_control_assert(data);
-}
-
 static struct regmap *sun8i_ths_get_sram_regmap(struct device_node *node)
 {
 	struct platform_device *sram_pdev;
@@ -388,19 +383,10 @@ static int sun8i_ths_resource_init(struct ths_device *tmdev)
 		return PTR_ERR(tmdev->regmap);
 
 	if (tmdev->chip->has_bus_clk_reset) {
-		tmdev->reset = devm_reset_control_get(dev, NULL);
+		tmdev->reset = devm_reset_control_get_shared_deasserted(dev, NULL);
 		if (IS_ERR(tmdev->reset))
 			return PTR_ERR(tmdev->reset);
 
-		ret = reset_control_deassert(tmdev->reset);
-		if (ret)
-			return ret;
-
-		ret = devm_add_action_or_reset(dev, sun8i_ths_reset_control_assert,
-					       tmdev->reset);
-		if (ret)
-			return ret;
-
 		tmdev->bus_clk = devm_clk_get_enabled(&pdev->dev, "bus");
 		if (IS_ERR(tmdev->bus_clk))
 			return PTR_ERR(tmdev->bus_clk);
-- 
2.56.1


