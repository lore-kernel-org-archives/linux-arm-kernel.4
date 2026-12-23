Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DEE606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 06:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=INYSohXy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfLubRHc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=; b=INYSohXylR1Eh2
	0R2DZW0WeFvsjg9NNQ7WMGcwSKPcT45qH3gYFfBrAoMPDW7gYLyGBZSSyzPD3qnzfcYo5KSFYhNTx
	5Y2r69kZ3omE29A8Lf4HuHW52mEUzJdPlDhDAAQCtAvf8OiPrkRkVNMaQ/MzhAV8ynvTX+hO8zonK
	F9hdAQ4mCdOp+Q6Iqp+cnb/LRPqGgdDedcr8qoBRiGWPQeOo5kHik5D/il3SajkjVf1NHF7diI3t1
	yfllNTP2FtPa9b3ve7BwywXeplbnxChOux/gtbCNkyRE7JafWz3CgjmBEAhBHhsPwuZLqT6TsKNFU
	Y9QpYGmj4VPWND6TsOSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFfZ-0000000CYvf-2QLA;
	Wed, 23 Dec 2026 06:17:49 +0000
Received: from mail-oa1-x31.google.com ([2001:4860:4864:20::31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFfN-0000000CYqj-2ZC9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 06:17:40 +0000
Received: by mail-oa1-x31.google.com with SMTP id 586e51a60fabf-483a66818edso809918fac.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 22:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006656; x=1798611456; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
        b=AfLubRHcGtjPgDrllWwEK/dZjegbkwTH/jUFdvKnp0BUW4OsMyhwAvCS3Gi/ZmZV2+
         feTdm7728y09lFsJmf3q9P2BbJQ2CXe+oQbbc5pQSbq47jSowypPFk2AQ7otobT8Iw4c
         SoNRk0drqjiMu6n+SM5xgHgoD2ifEL2VRmfzj9rbi+t1KlYnNsniafYPXg7rafi9OR1G
         zm9yV6UMEz4DTGW2zZINBT8E4a+wZggU5iqIMtZwRU41go2mvQnDWaqNuhDp2jgDhtJd
         //g4k3U2kqXAtjw9/NoLoqeuWPl7+dDpxouaImEhbpkOS2ZBig885cmyrpOPyAStFvvI
         7c9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006656; x=1798611456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
        b=fr6JHz839+cerHd6JpD2fti9yvUhRRiQkbBW2Y1H2z0S587cceYuDW9NKt34dU6Y1Z
         +PjvnsVq0YBVaizW7q2H7BhVW33Yh6grDa5aidpOTeb6wt+g+1chsDZCjV4ECgZb6lXI
         BH6uW4vPF+iZfcE16saCcUfhcOVrGKfwmJjg/odcT3DMoZ434P30ei3wOZl7R2YzwukF
         hnOT6TRh4/UStaeVQTQhtLYpdh4ZPfSTIq2rNH22fYW2xDr+QKxaijMjfOWuMj/77zif
         UaiNWaFK8IR0cFCHZFRfDTYhJuq9seaHfFCAZYtbNtzlQx+Se2GonhTgXIWOSaqfP1r2
         zzAQ==
X-Forwarded-Encrypted: i=1; AL+hErFFiAE4pf+jjaic8/83tQX/Ek6zeM10OSV5oZz5+XJR4/8uQykJDr+BcznxoZ1oeo9xsvHK6JmGds1YMRWHOrcG@lists.infradead.org
X-Gm-Message-State: AB4q+uHkP65G8W8Ei7AQibGqOV0AfKm7QC5Fk3ahukrQI4kShFeacOfW
	UjDlQmBW24Zm0SG8EtbRJUW+qlqgoFRFpHmnTZDqbdabH2b1vO85DJT5
X-Gm-Gg: AZFdTZcqOOqEeCtvhMBQdag9gbwOeaNw01RYN3VsJKgETsn3mddyC3DcIWKqNjW8dAK
	Bl7Ec6RLNkmvbTW9HLZie3YHCuf0u5zRtOGUewaaBXuURbww9AGmZr4XKgT+srish98LKksx8ll
	XwfIrubmbp1f8B8xfNuf9D49zRyconbZNau/31+uu6qqT7yMKriOw2Yl1LPc/3zclcC0yJemKee
	A8/sn9/3I7fWivfDMZC4lpEEvFumiUJaVcheZdH3Ivj822w6ZVR99nLjuVGFljjJeWciRjGDSUc
	nfkoFbjz4KwC/ojwQWplMcYCQ288/75A0xhYEvBeauMgvUSKbWY2BSSkkfgp11U+QfamZm5tw6T
	LJkM7JK9BNkMalhdjghdvGDcVP3njQClI8/pL+dd5kJVCdJ90THB0zv0I3VnEISP0VHfSEp1Kl3
	0wrP9uoZDUfLNGOXWYoD5qadXscrXdj4ZaKeyiRoH8CxKNS81ieeOPxnGs1TQfCMmS1/EJsvVA+
	wIfunTWdwN185AjX/IhMNEz0lHCb1SCDk7ZQmOAUiXvm//fxygkdeyzL+7amupD9YJIcgo+MPKX
	eZSQKGnG56rXLq36Lu1+RNEpi2+8zYq2UBSkOlesWW8vEgjCZp4R8zfSXfTSXo6xPPTOhRvNLk6
	cBEdCI2QheQQMOsFrXSVPqrqgmjJqyJeJ/857iM6nzkPVQ09eZ+2Kh6IJxkK4rj7nOyaycuquu1
	gYxM0unzLjxvZX
X-Received: by 2002:a05:6870:160a:b0:4ad:827b:dcf5 with SMTP id 586e51a60fabf-51a76637b90mr3999080fac.10.1798006656558;
        Tue, 22 Dec 2026 22:17:36 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:35 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Lucas Stach <l.stach@pengutronix.de>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/2] pmdomain: imx: gpcv2: Unregister the domain devices on errors
Date: Wed, 23 Dec 2026 06:15:35 +0000
Message-ID: <20261223061723.2810326-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223061723.2810326-4-oss.patchbox@gmail.com>
References: <20261223061723.2810326-4-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_221737_690351_7F39DDD9 
X-CRM114-Status: GOOD (  13.26  )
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

imx_gpcv2_probe() adds a platform device for each child of the pgc node.
When a later child fails, the devices that were already added stay
registered and keep using the regmap that devm frees after the failed
probe. Unregister them with a devm action.

Fixes: 03aa12629fc4 ("soc: imx: Add GPCv2 power gating driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/pmdomain/imx/gpcv2.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/imx/gpcv2.c b/drivers/pmdomain/imx/gpcv2.c
index f3b805fb11d6..b46074883ce7 100644
--- a/drivers/pmdomain/imx/gpcv2.c
+++ b/drivers/pmdomain/imx/gpcv2.c
@@ -1506,6 +1506,11 @@ static struct platform_driver imx_pgc_domain_driver = {
 };
 builtin_platform_driver(imx_pgc_domain_driver)
 
+static void imx_gpcv2_unregister_domain(void *pd_pdev)
+{
+	platform_device_unregister(pd_pdev);
+}
+
 static int imx_gpcv2_probe(struct platform_device *pdev)
 {
 	const struct imx_pgc_domain_data *domain_data =
@@ -1593,6 +1598,11 @@ static int imx_gpcv2_probe(struct platform_device *pdev)
 			platform_device_put(pd_pdev);
 			return ret;
 		}
+
+		ret = devm_add_action_or_reset(dev, imx_gpcv2_unregister_domain,
+					       pd_pdev);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
-- 
2.56.1


