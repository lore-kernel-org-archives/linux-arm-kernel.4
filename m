Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6980C606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BVsX021+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgNfdfwq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=; b=BVsX021+WQu2lWNruGkJJBvilZ
	ZcT1Ix75CCgbJyGN4grM90FqQWSiuKRdKt7mkgXXHIiVpOmLqUPNZcGGL3847IJv19QJ9dGr3dlar
	RLVzMaXXQOao6plZbhRk2ccV8KIFR54QWwkQj9pGqkQpOLwF0/9ilLA8b9jJnS373KoYFJJLjoMKy
	la1FevGPnlOhPc43xFXhZ4jjmCIzOQbRkIL3oWaQyhiGvkf3K/M7dFjbGfr13yhDRJoGa188iqQek
	cvv32rVJrFYqe9h89b8Sag+NfAlv05qKrZy3dfKHcYxJBv/gJxSnvNrIJgYNXpDS6XNoe6sbmGoVI
	B37d8rtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Kk-00000006uKp-1Jrh;
	Mon, 14 Dec 2026 09:27:02 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Kd-00000006uHT-3tar
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:27:01 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2360126f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 01:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797240414; x=1797845214; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
        b=ZgNfdfwqM/niNwggwPRu6h+bT2lS4MB/PDnoeG3ykqOujnOLkAxLwpJSQZjeCPagGp
         S/XMS9EcgDbxiBWGyhUJfQG/yzqiLNzTif0zB5UXaBsyJGbD2TnfKpkjtU/LSga//Of8
         mxMsycwMOvdYtCoPqjcS6qbA39zzbKDADFUitYR6wwmdESoqj9gFqX0Aj0c+fBV8u5Jw
         GODRb/tOeHPpxO91MYLGeyfPdpslfffFRyhcgvOzfOPdq0tWynEQZQbEo82ydxaV9JPY
         sEHhdzO3YmSYbNWH/nnn5LrgZsX8byeel/4f8HQf9HEsArn25BW1/17PRDI7+DUfMm/w
         kpzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240414; x=1797845214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
        b=Jjne+xoLJrE/TSHij7h4RSb4tgq30ndMiLYV+l5shjykMI6iiWErz7op3U+9/nl4jN
         tp2feKKUVIUhiSYzt6/72BaRRGKpgiXLQSwFTIbQ8RnGL9yoVeDG/CxlmlaAbYaPvJpI
         lyAmsmVHwAECeak9hZPz9lj3x8sg8qJV4pzWilACr4Z9S8kJKxnqfAJbxemu8Wz/D/v+
         nouHxwh6JaoKYFhUXVA28ZscN+KhK3jrExJ+hTuM6CkI2TQZOBhsd5UW/T+lbOKKB4ee
         jRqlYgXyZH3yN9XuqbGZmpzbxRU7tRVA8Gn3GTwGbs81kDKPrr3EWPo95khtvnW6JTKe
         558g==
X-Forwarded-Encrypted: i=1; AL+hErG45m/vq53+y/UqUF5poOmKWQUXCyj45WOojGdhux004yA0Umne08xmKLLqjFy/CeJ8v+fbXdZ+0KkfC81UHgrc@lists.infradead.org
X-Gm-Message-State: AB4q+uHW+st4UQsEzyW2g5lLgNgN4CS4PMfJHyLMZZ/7yVnqvGgVmDbk
	wn8pCoWMPw+q2LlsX9radWN9Ma6TMpkjc1b/pnr7ZSq8LUHJ4KNmWcsZ
X-Gm-Gg: AZFdTZd6BVD0vYb12W0TLaeJUwcvQrx/HKX61TjP8vsvXYP9JCbNkZ1Ks0a2GsjkQv1
	WFpGDTMuxY6WBe8IWKxyboIsTRuDNSFRGrDZDAmgx54thwLaz/I1ux71NpP1jLDZVmSuS/orMPN
	dK8JA7eraSd+yptM5fbKI6F1LocP55E4I8kg6dL9+zHLk5KOo3a2S4El12bVULsCIqP0VodbK2l
	GPlZ9UEKo6aquWqLfC/McbwgMVKsxOMwfA4t35XkF+dYsuoESYcVB2SvkMAEfqlWh3Ffy3bqHGD
	ah+Jc5DD2+5NjJ3FsvU/NYphGfqizO3vPdyLuFsWp4cPjVNnuwK6NMIDsL+Z0Hd6mqixrDkreoT
	WB8qV9AWJ7/eRcLz1CYj0bmgoDm8qG72li+saUV5rGhp0NZ7C2xsNb52aCx4iiXl2HF8iReC6je
	cJI94n+XdpfNdjrt9Nj4TcTg+uV9+tgsJ6Hj5+/MizZIIkoZ9pOR8yZsdhHbWEU/CheOPtDrvP9
	dqgrajrks93r4hqEr2yUorJuz+IzigOgzhK8WUnYj1ZVWuREgh5z0GgyreSmrXUL4BdHidYf7/S
	q/f+hIRQ1jzNdkWqjVLhOLiJRMtmbu4dPrPKyF7pKl2zlv/TSgnfrrMsOk5AyiRm89GbZg==
X-Received: by 2002:a05:6000:2c0c:b0:48b:1296:52ec with SMTP id ffacd0b85a97d-4e559b5b18emr9038092f8f.18.1797240413540;
        Mon, 14 Dec 2026 01:26:53 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d91cdsm9770465f8f.23.2026.12.14.01.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:26:52 -0800 (PST)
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
Subject: [PATCH v3] PCI: j721e: Check the error of the ACSPCIE syscon lookup
Date: Mon, 14 Dec 2026 09:38:46 +0000
Message-ID: <20261214093849.3877-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_012656_062507_48EA83BC 
X-CRM114-Status: GOOD (  14.05  )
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
v2 -> v3:
- Rebase on pci/next
- Drop the second patch: pci/next has the same fix in commit
  52aea5b45089 ("PCI: j721e: Fix OF node reference leaks in syscon
  phandle parsing")

v1 -> v2:
- Drop "Properly" from the subject
- Say that the error pointer leads to an oops and that the lookup
  may return -EPROBE_DEFER

v1: https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/
v2: https://lore.kernel.org/linux-arm-kernel/20261201113427.342670-1-a.s.protopopov@gmail.com/

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index 25bab8c8bc12..ea17ca321d7b 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -337,6 +337,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 

