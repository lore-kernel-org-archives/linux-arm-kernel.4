Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7987606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 05:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NfLwCqua;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=D4yyNlMD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=; b=NfLwCquaSAYH31iJz7Ng6ZUvTH
	dhzT+OEDPVenKLa+tOOAXmCj0DlPyrn89mA9241BZDwcNtxvxgKcWPgPkyhavTFbo4Oq/iV8xYgNZ
	aHq4PegQ+UGzG1TsGRF5P3E1TfLs355rEavNzHgrH9CflTU4rK9IFetEVguUNVwBSzve3C3qHU6Is
	H5D5MHkD6kfjWfqceAZHxmjGZDmVBcSmYXizSvz9nJWSsPpVUiOAulRMq+YKoyuRNCg4YViP4djHB
	75Uql8lwzlQX4O0RyzohANxCKT+derOYrCimEgmYlEgPY0vdwn1j9X/hnddDPk4kKEWviIBWZu0ld
	cAF34SEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEUT-0000000CPZb-2bsy;
	Wed, 23 Dec 2026 05:02:17 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEUR-0000000CPZB-1XJ0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 05:02:16 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so664084a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 21:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798002134; x=1798606934; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
        b=D4yyNlMDbTSIrPrMIVRuRPObTozevj56Hk4FMYMWU5HNO2AEOrH5fJ4B7qGe9Fcf2a
         Oa5ZCQTTfZqTs9/XCf/l4rVlUHnzpXUVtgRAnmkgsastqm4PFc1Vt1YZPcgB46XK9R6V
         Ygxj6y8a1gcy3L3v6EHGuEWnqBDVsVYM+J4q0pmkSNKCx7lCwn4VXL3XwzeEQd8qArvc
         9FlwxOzDP8vYrjZgiKgEAYwbeIhV+Aexr1DYFjrKg9zOxUFXAdN3x3ezLot6yNpTu7js
         2rjiDx20qdSWglvW5T0a/1AGn0qrW82+mpIU73NiFKtqiuRf1QlSCo76HbP+OxCMVYVA
         mGeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002134; x=1798606934;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
        b=Fxq8MnSNmSoV0dEMxQ30klawbLPAeU71OAqlx3etvZ7RTHZMRPlenHnK+9saDpUd1O
         dL4AuVyXHQXhMzoCkKvhccLUkJPt4dbKgysZZHV33iBp1speqrbChpCPD6O2YTqVkCME
         H9XGPs3txMYCF33waR2qx0Rgit/hy4ci3qbp9f27Ate/vR+gdOxREozQ2UpgdvngYBoU
         8oBO62ylKNnlrc2S0tT/GLDAfyKi6zznHRmRDfRIkzm9igT4E4qQCjGyl5bQH2sg/QYA
         EVVknARBZCvoRKjNc8mbfwrKsx6feonI8MiEAFKMlNa1SRKOc7/qPg7x/O56FXvknMJT
         S/Mw==
X-Forwarded-Encrypted: i=1; AL+hErHQn5BY+7sPWYO11r0YZms7JqgOtwpALOyj0Q+vDwlJsPzK3j0LrW87xa5INSeLElADsN7U8BOUpagR3grQ8uA3@lists.infradead.org
X-Gm-Message-State: AB4q+uHCP2rqHB4bFIBYkIVnwxVuQUeG5abVAPPRRb7BqJ9hYW0heaQi
	Fe6Jjd/r0N1kHZYj86cyvqqR+34GsVxhjdIHvcPNJRGVs4Sb+XLVmmKD6pGj3Gxo+yw=
X-Gm-Gg: AZFdTZfgKK45KUn4lKmiIHfWYo8YuaimeQAczGKVRwHcETP5iDtVj2NVzat5cv0PToJ
	WvbloTb3pjranRMsq9u0tcVQ0dgqVHCUCRupdROGPHRSwPQNpEFZtECgYQ4G6q3B3CjTbLWeWhG
	sJaMYmyHuXXLKhocJ+srOKiZunXy/2GuSM+rW7sEZTzwAzCrG4RVkBEEGshSUhIh265nZOk/fw2
	YlmPmI3ciMsobXq1yMYJs+lfSybclU7U3N3fZR4pMvk98wprfxAEyXaLtPY6aR31iFBFtkvTO9R
	K9fDVKIT64iJeSSifLsi5N4n/+XO59YQBkMXZ8mcHGEwgEb21DJ44wPkT4ihYNzT2bsTGebrSAZ
	wbJOLkEG1QZCuQZAIFPoTSCt5iOUqi+mj9p9gKO94z8/b1FeIfYxi2NDx89UkXep0/hJmzqsm3W
	dPFutKHY8WjuWzykYLMgdd3bbcuID3SlD5WhVVZ9BupJRurCf68A/xJRpYf7TNiHemrvIzL482B
	0r9rF326UNvHJguGRR/B+lGnOKXa3VKF0msgIz1iWGys3VYDjagoZRTissg5zJLP+JIWVeCg+dH
	d3/RcR8naYhQ2kz8wluDe0zOsI+vCDdsSMas97RKCuecXehktKdKaAoN9I6+WesEjZisMItxt0Q
	m5/g9tL659v2kE4yIdLP1H+f7Ie2RjVCjNRw=
X-Received: by 2002:a17:90b:5185:b0:3bb:a327:a34c with SMTP id 98e67ed59e1d1-3bbbb7dab94mr3845577a91.47.1798002133851;
        Tue, 22 Dec 2026 21:02:13 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm14653387a91.14.2026.12.22.21.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:02:13 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Date: Wed, 23 Dec 2026 05:02:12 +0000
Message-ID: <20261222205600.1-1-william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_210215_410741_9D1C86BB 
X-CRM114-Status: GOOD (  12.42  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to the AST2600 datasheet (SCU040 Reset Control Set Register #1),
the PCIe reset output and output-enable bit assignments are:
  - bit 21: PCIe device PERST# output enable (active-high OE)
  - bit 20: PCIe device PERST# output control
  - bit 19: PCIe RC SSPRST# output enable (active-high OE)
  - bit 18: PCIe RC SSPRST# output control

Commit d3d04f6c330a ("clk: Add support for AST2600 SoC") swapped the
output-control (*_O) and output-enable (*_OEN) bit numbers and named the
active-high output-enable bits *_OEN.
drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c already programs SCU040 bit 19
as the PCIERC1 output-enable bit, while
Documentation/devicetree/bindings/pci/aspeed,ast2600-pcie.yaml uses
ASPEED_RESET_PCIE_RC_O for PERST# reset control. With the swapped values,
any DTS referencing ASPEED_RESET_PCIE_RC_O (19) toggles the pinmux
output-enable bit instead of the reset output bit (18), breaking PCIe RC
reset on hardware.

Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and
ASPEED_RESET_PCIE_RC_O (18), and replace the misnamed *_OEN macros with
active-high ASPEED_RESET_PCIE_DEV_OE (21) and ASPEED_RESET_PCIE_RC_OE
(19).

ABI impact rationale:
- Pre-compiled binary DTBs are unaffected because
  drivers/clk/aspeed/clk-ast2600.c maps numeric reset IDs directly 1:1
  to SCU040 bits without referencing these macros.
- No in-tree DTS or C driver currently references these four macros.
- External or out-of-tree DTS files rebuilding against this header that
  referenced *_O for PERST# previously compiled the wrong hardware bit
  (OE instead of reset output) and are fixed by the corrected numbering.
- The *_OEN names are intentionally removed rather than retained as
  aliases for bits 21/19: aliasing *_OEN to flipped numeric values would
  silently break any out-of-tree DTS that worked around the swapped 2019
  header via *_OEN (20/18), whereas removal forces a loud compile-time
  error so affected consumers are audited.

Tested on real Aspeed AST2600 hardware with PCIe root complex enabled:
verified live DT reset cells (18/20), PCIe RC link up, and downstream
NIC traffic passing with 0 errors.

Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 include/dt-bindings/clock/ast2600-clock.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/dt-bindings/clock/ast2600-clock.h b/include/dt-bindings/clock/ast2600-clock.h
index f60fff261130e..262b98a5a869e 100644
--- a/include/dt-bindings/clock/ast2600-clock.h
+++ b/include/dt-bindings/clock/ast2600-clock.h
@@ -118,10 +118,10 @@
 #define ASPEED_RESET_DEV_MCTP		24
 #define ASPEED_RESET_RC_MCTP		23
 #define ASPEED_RESET_JTAG_MASTER	22
-#define ASPEED_RESET_PCIE_DEV_O		21
-#define ASPEED_RESET_PCIE_DEV_OEN	20
-#define ASPEED_RESET_PCIE_RC_O		19
-#define ASPEED_RESET_PCIE_RC_OEN	18
+#define ASPEED_RESET_PCIE_DEV_OE	21
+#define ASPEED_RESET_PCIE_DEV_O		20
+#define ASPEED_RESET_PCIE_RC_OE		19
+#define ASPEED_RESET_PCIE_RC_O		18
 #define ASPEED_RESET_MAC2		12
 #define ASPEED_RESET_MAC1		11
 #define ASPEED_RESET_PCI_DP		5

base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.47.0

