Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3B2606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xbNsiw3U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPyN2DSR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=; b=xbNsiw3ULHA5XhMadztrloue5K
	L0tKEYazyQYnxnPEPFvgNSSVht2RlE0YTIKrlgF3ZrJvwq20eNV5v3belAWewc94sap/w6HFf5dCI
	Ml0t9eZRBt8xMFedv9VDnXu5OzpHBlMAM8J6gAmRobyAKAsXhAmGv+sowN4KlIBVfLW5tA8tOkH4d
	ruLKUaTjDfzNrtV6e6VznMgWE31IxYCbCO6A2NSUx0CPx5BdvFUTfz6fiiTUVXL+ZFKS8EhHILYRx
	sKBmb5SEwRsAuMG6ORolLGN6lBulW3sYCoW1EZ2ZuNH7J/iaoT7xcxKDELLisBfFQf9bqsRPK+Cbc
	tnYWAURQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfpT-0000000CICy-18tf;
	Wed, 16 Dec 2026 03:37:23 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfpQ-0000000CICY-16Mv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:37:21 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so640512a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392239; x=1797997039; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
        b=sPyN2DSRpcTNsJU7h537iYV6CkIcyBM9/Mknk+GT59I9p/7qAnsumGMXUKh+lmbXVI
         BISLuAr63QKaoNTCqXf8T25n2xC4sREjBLSUJg+KRJzoqIcW//9Py7r6FmMWQZ4+BFj3
         9m/RsMF3eiXnzIANYz/et3l7bicMLUbnEvj2uGQlwdv5X7FEBNm/kZloWibpd1GTWySM
         ckg002dfAYxDO9MRqZZlYPorx48PZLUgQocaEOjEycSgS6YgkmR7GeELLHxezWIbhpk0
         KSPdNfMwquyV1kSMpIvD6VoDi2XXoUkPnPoD54GLiqprE2y6lh7L9WZCT9d4y8dFthpK
         CDGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392239; x=1797997039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ij0QQjN5YCs2BlNQ4j23VUoXasi7jqcmBH1q3Vm5lIc=;
        b=ymLkAWtSrbl6IwArRzbgPYbEGerAVsB8WPAE0T1W299Orh6fHkcmtuyDKKlwiBeL5v
         rYnbChF0FuGam7KiML0JIsFCtNdyFbkzTMJFUKpC8Yupj/jnRCtighjv/NFVmladY8RT
         6GcClUWHVhz2akFDwrXwN7JfmYxWcFyOr5yfcrIb/gEc6EsoXYqC0yM9eslRPoDJ/1zj
         c2qgcGIbBvaf70w4T46vYkzNv6cNcAr8l7l26WNShOwiaxRWgo1uSouxJ/gdgxsapK5x
         liuPyfykK/U8uhcELfdciNQ75hKsP0c+Lszy+A2Pl58A6qv2yze799TD81xhlffjfFCT
         J/UA==
X-Forwarded-Encrypted: i=1; AL+hErHoZfAmW25mX4cKAXHlQEhkhKLIO4iAQp03vux5PAAnUcqgSt2YRvA/QgteUbLnI/cXvrOu2SqvLZQCy8o9oMuV@lists.infradead.org
X-Gm-Message-State: AB4q+uGkonzscKhsBTaV1IgUzOeTj6bLwO7jKxGQpyp29bvjpa8+ifzq
	CkKQxvHD/Z9ybAgsWteXcmVDWOoy1Q4i+vyZ7oi4cMs5lAZu9VBkOF2e
X-Gm-Gg: AZFdTZc4eDkiObFX5vyZQsjjpYG7w73mzHVCBPqUmvbjDNiCHoedLgaJS8vg0iv0G5a
	zMiHE3mvh/a+Hx/xiOduJWNYImX3mYEgBQckUIROk6oIkmu+RE5bgVhPzwqWtreLgcmtnmoy9Vb
	3kXGBHvJ4qXUDDtZDPahZ5KjLnoHycu3vyRUmf9JsRW6WQGTOIY+xCT9Mv96DfJ26e0t9UgOIrQ
	xP0Xzp1okMlruYKk/DtQJbmWLCdpp0BeB0WFvzoWIlzB7AO1A/F1nUbXMWtXyrN8JHCoGTkbClO
	+Nzz6Fd3sf+2KQmCVaaoVAdw2JozNAvKl/N4pUBDlrX/tsIQwHJ8EY5V3BSq+ljVm3js9Xy494+
	DqimAbihxpjJB3BOqFiysNWvMBVFBTqLWKQt9DMwX7lowFhwOvQjw2+ZOksiltc5FOM1Pzut3zI
	JdXxKKBbj6w79cMhJheu5WGM/Jn1UBqWMhw3ZLh0Aq3iErPML9/6X8UjV2gcFN1pKKomu8gUjmH
	Uw9BS8dt3bQKEwY8TEFtniKLQWvLHlbpBEL9eO+c5L8zDsJ9u68d/RGbRs4qQbFo9O3JW6K1Qi6
	lZGmQQtRUSqtYjegDVMlMVLGg7+x+aZjlI2FZcRDv7z1Yswti0F92MBdHOBf/4OVAGdU
X-Received: by 2002:a17:90b:4a4c:b0:3b9:4665:f82d with SMTP id 98e67ed59e1d1-3b94c73a06dmr635089a91.7.1797392239168;
        Tue, 15 Dec 2026 19:37:19 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:18 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 0/3] remoteproc: Add ASPEED AST2600 SSP support
Date: Wed, 16 Dec 2026 09:06:56 +0530
Message-ID: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_193720_321460_09AE3091 
X-CRM114-Status: GOOD (  13.91  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2600 includes an on-chip Cortex-M3 Secondary Service Processor
(SSP) that can run fault-isolated OpenBMC offload workloads alongside
the Cortex-A7. This RFC series introduces the Devicetree binding,
remoteproc driver, and disabled-by-default aspeed-g6.dtsi nodes for
the SSP.

The SWVIC mailbox controller has been split out and submitted
separately as [PATCH v1 0/2] ("ASPEED AST2600 SWVIC mailbox support"),
which this series builds on.

This series remains RFC because firmware loading and start are still
gated pending two hardware clarifications from ASPEED:
1. When stopping or reloading an active SSP via SCUA00 (asserting CM3
   reset / clearing enable), is a bounded settling delay (such as 1 ms)
   sufficient to guarantee in-flight SSP DDR transactions have completed
   or been canceled before Linux overwrites the DDR window, or is there
   a status bit to poll?
2. Does the SSP have a separate SCU clock gate that Linux should manage
   via the clock framework, or is SCUA00 sufficient? (ast2600-clock.h
   currently exports no SSP-specific clock or reset IDs.)

Changes since RFC v1:
- Split the SWVIC mailbox binding and driver into a separate non-RFC
  series.
- Reordered standard properties before aspeed,scu and added a complete
  example to aspeed,ast2600-ssp.yaml.
- Cleaned up driver headers, Kconfig wording, and probe validation.

Validation (Linux 7.4-rc6 base):
- ARM and ARM64 COMPILE_TEST driver-object builds passed with W=1.
- aspeed,ast2600-ssp.yaml and its compiled example passed dt_binding_check.
- scripts/checkpatch.pl --strict reported zero errors.
- A prior lab build on an ASRock Rack B650D4U (AST2600 A3) verified ELF
  boot and bidirectional SWVIC doorbells using a cooperative-stop test
  firmware.

AI assistance was used for driver revisions and patch text. Hardware
tests were run by the submitter.

Prasanth Kumar Padarthi (3):
  dt-bindings: remoteproc: Add ASPEED AST2600 SSP
  remoteproc: Add ASPEED AST2600 SSP driver
  ARM: dts: aspeed-g6: Add SWVIC and SSP nodes

 .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi       |  29 ++++
 drivers/remoteproc/Kconfig                    |  14 ++
 drivers/remoteproc/Makefile                   |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c       | 146 ++++++++++++++++++
 5 files changed, 304 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c


base-commit: 4083b4f1d813b8bf9ab46f41b85459b90a0e827d
-- 
2.47.3


