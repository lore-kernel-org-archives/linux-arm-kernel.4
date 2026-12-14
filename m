Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA62606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XI7kuTMA;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oIoG4HGH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=; b=XI7kuTMA8yVpoIMDi1nMIZgMK8
	oBu09kBrFckr8tfuNbj0JqsrNSmEZvyyOyq0wiGe5H/JwaIfBNxK57XDRveHBgTTRz3U2dUfwWLUZ
	/XId6j1Rj22HdRNQHxDXAzsK9IuNlzV9igT9CauP++AabvMtmidC2foq6TtyLIvQIZ85GL9fJyWoS
	oL1B2i/V/uluiYPSpYB3Y+Sl83iE6g2RlfuK/Rce5aKvHrMtE/NrMcjL/HE+UTlIOy2SPVaqvgRqe
	BQQ2kTmwNICPf3F36bl8BDQkBqCHzx1sh/Jg7IWAMb47lkK1PLYkV+lllPLSURn1oCaWSMB2ghTu9
	ImmC415Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEZR-000000093Ti-3k3M;
	Mon, 14 Dec 2026 22:31:01 +0000
Received: from mail-oi1-x245.google.com ([2607:f8b0:4864:20::245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEZQ-000000093TA-0CNR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 22:31:01 +0000
Received: by mail-oi1-x245.google.com with SMTP id 5614622812f47-4ab4f652f9bso87653b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287458; x=1797892258; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=oIoG4HGH4WdwuCnrn43/OvLcFYdj17UHPVM2nG96Cscq/74806E6HAoZyfiKzcWm1F
         73dyDMq8J2qWnw0l7T17RBlW1ZSYexpfzSUZPViNxd7+E0LBSHy6+dn+ZDUtsnmwrFaR
         zFSdVnFo51dnNx/bR8NtRn/+g6W+MVNPW9AKH1hCGaOuaSS4PDpdfv6nxtK2Okq7Xw5c
         ZjjuJBxntvdtL24gAfsxuB2TCVF9xiQTmVscxQbuMIEiub+Gc22Px1KBVryjDbhlfFxf
         bU7xYBdtZGPKECggpQQkOqq5Mc3Lb4BYztC34G1uMTeuD8uZsu1tuLsql+zT+uBI6Rav
         Qyyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287458; x=1797892258;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=FrFcmbE4RznI1pZy7UNLLCA6DFGSKioSzYQZmfXx0caIP3vh+sO+mxMqnc0/wJzHw6
         HQMavRn7cdrLVpWFeuxf+8Q0cjDA1ND5d6PGFTIr4rrPHQOP4lkR4m/nlFh781YjeJRJ
         nIE3ZPjZDQ5AOXPzupCkhoW1TqYVZRONw5GlT4fRHKXdQeMB197B4SmipyK3PDYgkOBf
         SIAkUUigmayGGRAv9dSqfERIjoKT9WUxwJGD5u6RyFiGcUYJ24J9SAxuIZsToAfcbTrk
         EQMTG9CF8Kkb83WkmaN5lk58MNgw3V3FaNtqcmPgg0hDP2ypJH5qStiwBANwxD4kVUPF
         d8dg==
X-Forwarded-Encrypted: i=1; AL+hErHCQoyXPTshqMBdMVLLAkvRy1mReislmgsv518CcjpDNoAkGIwY83Qp8IEcw8cx0jVHixX36JV79MeWcJR1/66Q@lists.infradead.org
X-Gm-Message-State: APuU4Z/2Mys1xDRGtBFS1JePsHASVFiIwftX8+9tqivOjf7UVC4HIa2E
	ZIlk703ldPPEjXaMNVh+OZ+3OoVuc5+K/lLZ2X7dgSQjHDkUAtSHrAjc39ghpilPqEyhkGjerfz
	0fQ==
X-Received: from oobcw3.prod.google.com ([2002:a05:6820:1d83:b0:71c:3bb2:2680])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3d3:20b0:71b:16dd:fc29
 with SMTP id 006d021491bc7-71dfa1d002amr84093eaf.68.1797287457688; Mon, 14
 Dec 2026 14:30:57 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:53 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222953.2480329-1-elkin@google.com>
Subject: [PATCH] PCI: j721e: Check IS_ERR() on optional acspcie syscon lookup
From: Elkin Cruz <elkin@google.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>, Aksh Garg <a-garg7@ti.com>, Rob Herring <robh@kernel.org>, 
	linux-omap@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_143100_086081_09AEF231 
X-CRM114-Status: GOOD (  10.22  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syscon_regmap_lookup_by_phandle_optional() returns NULL only when the
optional property is absent (-ENODEV), and returns an ERR_PTR on other
lookup failures (such as -EPROBE_DEFER, -EINVAL, or -ENOMEM).
j721e_pcie_ctrl_init() only checks if (!syscon), passing an ERR_PTR into
j721e_enable_acspcie_refclk() and regmap_update_bits().

Check IS_ERR(syscon) and return PTR_ERR(syscon) to avoid passing an
error pointer to regmap operations.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d4..961674ba3231 100644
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
-- 
2.56.1.987.g2ec0ab4260-goog


