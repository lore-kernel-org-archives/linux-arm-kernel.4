Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89A3606A681
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RFCRvAk+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffCJDlT5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=; b=RFCRvAk+XwF3PKazCau919lo0A
	+3qi7GxIloB8oJhg2tmW8TEP8Ov7Hli01o756WNNXPFnKv6rh5Zq9VTFXw9JzjKSa7X5f7f8fYY1T
	hbzMWPoKnhTHimjPc34q9DcyR+fDY+Qow3b2P+NiRIW9VOaYFFEPODiEg0Fs12dU4icwlpV6Zs5Ge
	pHkaStkAAzm3p2rSys9rPZnEmH8WbqTJFiq7UHO1xRvEpMYlNvKnwPOl6J/drTknVG33PuylR6rZ4
	b5/T5TQcxVP6krZCvVL+Z0UlwodkhtpoFVUDnhMHmFWyE6M+zYKEn6fpA2Y+qEEqqhc2VGBW+w1fA
	jB1fcCYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLwf-00000007Y3f-2PZ8;
	Tue, 01 Dec 2026 11:22:49 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLwY-00000007Y0A-2PbP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:22:48 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so119818805e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 03:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124161; x=1796728961; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
        b=ffCJDlT5EVx0n47+fCb3Nx33D8bIlvVUv/VPYfb5CV79qMwE/nV+XNEolr5SUxXpHx
         ICjvIb00h4n5PtTVVqCDYFy/WROKxJj9wiqoyPNvbVuuv0E9+1UKPswEBJQZPwY9ORCq
         +K9ng1IejHRB62lmp4vTY/9zRI2gYpyreE2m7P+9N9xp813zEVPPYNEBsPmY/HiBO0ay
         uvwtov0pMarYZrGdO24YdrOOhRi9Wp+OcvS+qe6AXdI/0p1u/5Ylv8ZQzU163TJ5xAcH
         SHx9E8dz5mKpUsgCMNey7hKaUBlWedyQK0fF40E/IOvrXPrkGSTBMrlTCQwLvah1YWhW
         YqCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124161; x=1796728961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
        b=RSu2q7A5tq//zUN4A/Ib9ObKuj++1Ys2y/QF9Kk4XIdBxNHm03senT/dAMDwgiEpWP
         pcM+bMXcoHozXaXVQyYE1zZ3deMAJ1yKWUb+U8wzmyQWeUyAmTAjMrxe1xAkL5lxwWdl
         LdndHExQK+qCujV4Pydjo5/Kffa+aJoNKdojgn15RX1HyWevwVPXybiDTdEmKRYNGi26
         8YpNAyLettDB9214UXYMErkt8pmuvP8Fg5YDkEimSiLqdgSICDCtvi5CCT9zZJa4EKj8
         4JYvZn9sMZ/dql1VwuN5hG8L8j3tOgzP5Kv+Ldmc0rrcjiOp5ZrrBErFqMY1/XUyJwUG
         QSeA==
X-Forwarded-Encrypted: i=1; AL+hErGbzO/DnzcYQlMHGAVNRgoqd2ZVgw4BthjxTGQ5X/g2/lkCp1wVZcfBElXBQhmB1Jb7J9YaSoJdY3LIVuWfSyIa@lists.infradead.org
X-Gm-Message-State: APuU4Z/6hLHLfDF+Wj0Pz62WZVsx7QptjMNOXknu2+QkQNosmIST0gz2
	s30FFZousANghs/Rv6YIZAk8/nLhXXNLEqOh5J5mnnFNPLz05DTmj2J1
X-Gm-Gg: AZFdTZdSER5u+PDlwGmrgVTrrVnyAmcYccV8j8bdMNWzYgtDDMiAV2/r8KoJSXl9wDK
	lRarg2jtRxk5zKl0un9XNZKgLolQ4Arf4Qzb+bzhPB5QEreX6SQYRR0G+8K2JdZf9o4zoAjtz+b
	jDfqMJl/orOxeOjHcH5s3KmuqIfz8vJM97UOeyAdLtyg98847uitsVvq/k/qWtzJOEawABqhWhA
	AQxQIn0n4ludyMXGTeXeWGV2dX0NI8GliFMg/zLduMbqEZKEN/MklX6fMYwapGEWvAmfFX8NWxg
	JWf0heK0XaWNAEF0LRUExSlWGXd6hbNnvxlniYELk+KqFiqKpEY5mUoqlAtCt3jcJotStpcNHL6
	bH7903Ic6PYHOzOcA0/aTpg8UNeY+CKGbkpMrGsWsD06I3puGLudNvic7hZdEB1ZHKa1wiM1RJ5
	SEOOl46QvObsPnpimNVyfv+RKJBwB87SD1knXYB4gF6TZ74kgL71n9AV5jN41LR9zVKt/HWXbzz
	rbkn6zEW4DiU56lnynBUojioHMOFaI3Qnd99grK5n++8xxKpO6dJALsKsVlbM5gQnlaBx6GIW7f
	ln7kyW6MFPUt334QkehJHq4o18QVC8hLthmqCyg1UgPYNXc=
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr755579455e9.6.1796124160587;
        Tue, 01 Dec 2026 03:22:40 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm110261205e9.7.2026.12.01.03.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:40 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Aksh Garg <a-garg7@ti.com>,
	linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 1/2] PCI: j721e: Check the error of the ACSPCIE syscon lookup
Date: Tue,  1 Dec 2026 11:34:23 +0000
Message-ID: <20261201113427.342670-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032243_943471_06A43A4A 
X-CRM114-Status: GOOD (  13.48  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. The j721e_pcie_ctrl_init() function checks
only for NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
which uses it as a regmap. This leads to an oops.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Propagate the error, so that
the probe is retried.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Reviewed-by: Aksh Garg <a-garg7@ti.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
v1 -> v2:
- Drop "Properly" from the subject
- Say that the error pointer leads to an oops and that the lookup
  may return -EPROBE_DEFER

v1: https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index 822602836b12..fdae51e368e0 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 }

