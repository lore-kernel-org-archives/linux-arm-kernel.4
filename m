Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F8C606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vCG+4wXz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUWh7lIj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=; b=vCG+4wXzTHstS5
	9w4rG280AhMRfedMG4B2OiuG6F9GTNLDcGc0Pz+BSSWAHsqYb0mdsfSIngL0HGlDrCEBq+iIzRFIb
	uD/R33FZ9mSec+hA/IiAV8/6Qon1/cwh98VCqiFs4YcuIifQ7FzzPUnTd5IwATxs20Ry113fOIU2Q
	Hc0+/6pLxbYWS1CSku/sTu4w8tqniuCWJVazJp4AVP1HKoGT+lh4qxVGYzcp9xod5zT8TQNXCKUbV
	Z9E7nCLIZFm6QNRSCo3T+Kmu8HzanRAuScCw81tbFwWA8Dh3MUGSj5BJKgmNvPOjn2F1CszjwtbX3
	PPkqJLI+a6zxR5cbeMrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLwf-00000007Y3p-2mwP;
	Tue, 01 Dec 2026 11:22:49 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLwb-00000007Y1g-3n5l
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:22:49 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so98661875e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 03:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124164; x=1796728964; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
        b=tUWh7lIjbh/XYf716ilws89R6uerSrGDnVqSWzZWDXQRwtF2wbpFLYGmt8O4dd2578
         TXohqcwxKNuQ2z8t1Xayu/cUUatOg89sawlTp0zOab1irDara1Fgnoxk8UZ/lVeesXyG
         RjH71S6jIdeTVdG8NMSYePu3EtrMvXwhMGQa+vvDdI98xH8cY/iC+zywmnhOy++iTvEw
         amADtKr4hjRVaTzD9g46dl5TnCPT+0MtNKeoEQJWvWn/KiOBVjHf/BFHsqSQImcjxNE6
         B2mSl8C5eRT38OeE58S26WjrhyNgBXigpb7lTZzbOfIUonCI58GTAwhHw0DtjzMniK5s
         Sh+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124164; x=1796728964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
        b=hqGPSzrsrZMfxPpzowASOsQIiSSEIIP5OUpvQEwcMTbQ2pC8BiK5s1ENIqfGoCcCbl
         f96rLHVQ9yyJ8X1f9W0lBsVnavPJKcBDfRSI/9oCjvBZ+t5nbHo+kEhUvH2Ti/MX1Q+C
         NT165D7XgRPupPkHMkYanEZIT1tNC/eTPuFlutnUDTuPwdfKLyVPvPDutdkS5aaHPE8h
         0rTGq0z256J1QLmDVsxEF6wJMnFj/N5G78DE4SO+nGETlzPjADi59rIUP+t+QFzaKmEi
         3p8iiPHeL4fZAj/QvnKh9p5FVHI8Lo6K3ozngJAJ1WOfKsfUCLnlsT+fri/Q0tnqhVGf
         NZ6w==
X-Forwarded-Encrypted: i=1; AL+hErH5cURa774CFzUSFxj53JoDuKTjdlvFzCxRm9SDyLHBjSLkEJj9MVAc1qkgiI5vw9kTUBkPgLIJWdm6hARRhWHc@lists.infradead.org
X-Gm-Message-State: APuU4Z+xGQlNKA9OfNbQxns4M02FG/V09fLCRUl1/X3JRT1qp0Qbt9rB
	2G7gcEwjxq4uLfMt2Yr95KICvaoBt2JVS3B8aGx58NsBxiQW9rOTvwI8
X-Gm-Gg: AZFdTZfLZZV7Uod3ltZjVK2utPwM1F4ix/meIk4J+uwX1kla/P3WlG/WhKvpJN0qW1f
	zIX2P74QKyTwiU+gU2Q8W7JS6e7oBSMHbWhWQetq+IKQz/xXtlMJjz+qrl57W5I+IUkHwXVaEzt
	4y6nPLAt/0iDopFumB+PwdUGknvHRnu2eiQT2gQ1v8haXgzezDTWIEllaATJt9M9wtWnG1GBqAJ
	x/nCgMfHySDhq+5kiK16Q/tGKCXpFqzLsT2Ey/8DuGivSgTY7d2WP9RSnmqYrbLwZl/Mc2DDkAT
	8Ny2Xpyel3jLopuK74pPJC8qpY5CiQsn1Ij8V6KdjBVIYUdpyPdnAD1UvRUQsqRO3EeCXUX7feN
	9K3xqJNuudWiGN/+heDTmkis8qKVUkm/CgZx713ZS5Ck4Axf4bKI6002/z9lDNdNXZJyB5WrRBy
	O/mfPEab2R+07K6ZABmnPNveRUbntysHx5tGsSoatuKuw6SQ9kQxVzn9wSCezpE2ArOYrjADscI
	vnd6L3wso02eXCATWBkQ4KSmELEEOorEyY9uh9czEhIIF/oG3JVes5EnREucm8kmzXuGvQJfopk
	FcaUfi2F9oQqR9SnxXNW4mOHCSdXCAD68q2NYR4XNgsaQZn5
X-Received: by 2002:a05:600d:82d0:b0:4bb:818d:8d8f with SMTP id 5b1f17b1804b1-4bb88818955mr909723635e9.23.1796124164214;
        Tue, 01 Dec 2026 03:22:44 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm110261205e9.7.2026.12.01.03.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:42 -0800 (PST)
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
Subject: [PATCH v2 2/2] PCI: j721e: Put the syscon nodes after parsing their arguments
Date: Tue,  1 Dec 2026 11:34:24 +0000
Message-ID: <20261201113427.342670-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201113427.342670-1-a.s.protopopov@gmail.com>
References: <20261201113427.342670-1-a.s.protopopov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032247_914213_6E44F459 
X-CRM114-Status: GOOD (  14.69  )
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

The of_parse_phandle_with_fixed_args() function returns the node in
args.np with a reference. The j721e_pcie_ctrl_init() and
j721e_enable_acspcie_refclk() functions use only the argument and
never put the node. The j721e_pcie_ctrl_init() function runs on each
attempt to probe and on each resume, so every system resume leaks
one or two node references. Put the nodes after reading the
arguments.

Fixes: 7aa256234c4c ("PCI: j721e: Get offset within "syscon" from "ti,syscon-pcie-ctrl" phandle arg")
Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 drivers/pci/controller/cadence/pci-j721e.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index fdae51e368e0..a82e208cb6bc 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -256,6 +256,7 @@ static int j721e_enable_acspcie_refclk(struct j721e_pcie *pcie,
 
 	/* Clear PAD IO disable bits to enable refclk output */
 	val = ~(args.args[0]);
+	of_node_put(args.np);
 	ret = regmap_update_bits(syscon, 0, mask, val);
 	if (ret) {
 		dev_err(dev, "failed to enable ACSPCIE refclk: %d\n", ret);
@@ -283,8 +284,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	/* Do not error out to maintain old DT compatibility */
 	ret = of_parse_phandle_with_fixed_args(node, "ti,syscon-pcie-ctrl", 1,
 					       0, &args);
-	if (!ret)
+	if (!ret) {
 		offset = args.args[0];
+		of_node_put(args.np);
+	}
 
 	/*
 	 * The PCIe Controller's registers have different "reset-values"

