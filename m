Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF9B606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FyIu8hlM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OY+a1xhU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=; b=FyIu8hlMQkIHgM2Uw8eHoPNGOz
	LaTV0LR21e9JvZDqu2L0eyqMpRsSZZuodDOWlFDKHoR9fP5BSkXiAsOukjHCM84KT2Rd+lutZb1Ow
	Sh+f0O60rTCqrhvDDGCUjSlf5EWeIgZQJFiqIhbTvut5ECTqjpzfJpMGaDSnjgeSuMuG8uN3E+8R+
	D1Cj4dc6k7fmt6r9+2WiIRTAxnrVjXrF0GmPZooMDDMsc+IAuqPVMqAOl9goUjxR45PPQHEyIOP60
	kABOC+C3uV58siNYoeeK/1NYO/1Tc8Lz9DZjVKNqRVqpz3L6Ygzp+oyAu4ompBebJDMd/dTOnEIkV
	UiaN1vQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLw9-00000007Xnf-1OXu;
	Tue, 01 Dec 2026 11:22:17 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLw1-00000007XhQ-2eiR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:22:15 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso82702555e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 03:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124127; x=1796728927; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=;
        b=OY+a1xhUiXb731bmjE1e0AcGzoOJ7DQh9ThbsZVrjKsRqBbxhDRDXOtkiAc3GgRa3b
         EsSALhsn65fu6uqQnBvjfrDMY3YFjJ2ZYscL6QGkZYcZ3DGMYJtRnMo2gjviHE5tiE0a
         qUQTeq+NCSPg2dowOQzVh6kN5OqKAyIyMHV9mp/ZvXHYO0ni3z/yAw4x8DufBPIrHTBT
         k8sHwnRDeJUvs2wZeU1VxTqvW9KqAljqtJRVdh8Uv/yL5J5+WR8mpkEgRdX0YKxjvENS
         7OIPrnp04qmGtxF4tyjQ2T1F7KRvv+VeyEh8yUh0lQufruRjw/mWpnhsTxVYCLE2QhLD
         MibQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124127; x=1796728927;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wg4A2VAF1qfHKMNe/jD352vqPzqYlq3AUli63qPx00U=;
        b=YsR9gaSV1bIZRPN0gG6POvFqk4hikvr9uhBxsL3vBsDgqMcmoF8npy+TmyVIphHLKy
         a4rkArl6q3Z+rbdFlxYY5E5R/G2whmBsMUBjrtAdmGGMzOZmAeGlrcBXwFqeNaSeCQUa
         sGb45iJue+mgsrozeMFub6BLbsXrFUpjxHdz/pkFfpsr031/H9z6vfxsaKw9WBpAbwDm
         JpziH4fPz4SZYNehSz3coY81MvpHyzI9xtBNRhfBxiR1VX//RK391UkK6/ZjTnNHQu7Z
         KR3lNKCZdPddvJDsoJ0sVLraiZhQ27Yhg0d+3P417hDvRfus9Ceo4ALU9IORcf/So9R2
         yuZg==
X-Forwarded-Encrypted: i=1; AL+hErGwExrX2liw16ipZXVR/1Hb1StL9woaF2pgDdt+lbNEzslnuQ5x2vnJ4HMgQFBH7iHO0RDFUldjJ0O/5XTuJxOU@lists.infradead.org
X-Gm-Message-State: APuU4Z/1jECibTSn0RLhlRdhqZ7DHZDSXzcupone8bmjiMwRr1DEsMBX
	se28VRT/eCxMNKzhDMbE7w30CJHq1y1NSX1CXwpF/Yr9GWbtW2xAfniB
X-Gm-Gg: AZFdTZdRusXb45F5wxR09qNddFjGj9GmsPauIwWOkU3cB19xvwXGXzrJBNakA/hD2H5
	8R71ATedAayf0Mi9hEC04N+0qKfzcZfk4tS2uZwydK2I74IEHfsoiIRFHimVKKt5gehtKJ6Izxo
	Cmlu9TnFbAKIOWQKZffoTPJCcT09psS3bnbGmXB8GCdhDTORkEXBglecVvXGVNFNmLhO/ilWgi0
	i2VgM9OSKsAcoNAbbjN2UHdHAfA3SkGGLmsA0RU8egyhHQ0YnWCPmdiCtrIjBqBh9Ios/SV+mIK
	x67ZRYioB39pYRhoeyMsDNth8Jhk2S7vh01Y+ufPronJUXMq6pzzS6kU+hmpRw2NApt11Z4shf+
	Sld+QUMcYFqB4jXnfj77TmqLBeXN8Y6yNQ8zekOgnvQyMyty6TEMXTZjyPqYmcQ88xGDhzoXfBN
	cYckJooEBGE8KxIkQve5EHZ7UK14MMpE7ppcPbc9FV0ar9xv+IIo4tvIjmMJ8H6uJTVx3ow7eQJ
	QofHji61vUEvx3gwl+ovDa6H55xsKZyJkfg8EHuCFTK5Pdv+PljhteQ8LcP9FmCJnGlH2Vf6GRO
	ZM3+IPlL/IuzcJ5M3G1eOvXOzKRxBpWTQx1OUSaiORD+57o=
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bb88811c82mr694942795e9.12.1796124126739;
        Tue, 01 Dec 2026 03:22:06 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm72545503f8f.8.2026.12.01.03.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:06 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ye Zhang <ye.zhang@rock-chips.com>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH] pinctrl: rockchip: Check the error of the pmu syscon lookup
Date: Tue,  1 Dec 2026 11:33:49 +0000
Message-ID: <20261201113351.342509-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032209_720115_492443B2 
X-CRM114-Status: GOOD (  14.56  )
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. Before commit dbd2317d7b9f ("pinctrl:
rockchip: Add rk3506 pinctrl support") the probe returned the error
of the "rockchip,pmu" lookup. Now it stores the error pointer in
info->regmap_pmu. The pin configuration code then uses an error
pointer as a regmap, which leads to an oops.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Return the error from the
probe, so that it is retried.

Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
Suggested-by: Bjorn Helgaas <bhelgaas@google.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---

It's one of three related changes, but for different trees.
See https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/

This is based on the for-next branch of
git://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git
and applies to its fixes branch too.

 drivers/pinctrl/pinctrl-rockchip.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rockchip.c b/drivers/pinctrl/pinctrl-rockchip.c
index cad602fa41ae..76e6ce2d52bc 100644
--- a/drivers/pinctrl/pinctrl-rockchip.c
+++ b/drivers/pinctrl/pinctrl-rockchip.c
@@ -5022,6 +5022,9 @@ static int rockchip_pinctrl_probe(struct platform_device *pdev)
 
 	/* try to find the optional reference to the pmu syscon */
 	info->regmap_pmu = syscon_regmap_lookup_by_phandle_optional(np, "rockchip,pmu");
+	if (IS_ERR(info->regmap_pmu))
+		return dev_err_probe(dev, PTR_ERR(info->regmap_pmu),
+				     "failed to look up pmu syscon\n");
 
 	if (ctrl->type == RK3308) {
 		ret = rk3308_soc_data_init(info);

base-commit: 948b743d6ce070e3d6a31806b8aab4f151e69178

