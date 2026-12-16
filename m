Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4623D606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yzo0Yxot;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7iBKCRI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=; b=yzo0YxotJxSdIM7xpYx9YH+W4b
	ARbt+6HM4sQTH+q8Bblob++nF5oJM7V33SWu7ov+t6Zu5yFQG1cs4tyHI/H/C4sASV1vLgBLPfjCJ
	BN0Ds2ZPNLH8foFo0b496WJVsLAC/csghCxInnClmXu2Q/xxSYb60Gb1JlZjZpYQklwYXcYYaKEer
	bYSv2z//VcuwNWsI2yaE7hR8P6YrEeAB8DL8oWunvgaEhMHPAZ0JCJYD5EnmGC3yX/sBYh1OC/c+9
	QowP+SZ44w4mQIqNuLZcPq4V1QHcPQmXbzkXS7fNsDV0jTK5UhoezvvlxmRkDP6CGPkfDheQcKmDa
	u7Lwj8Jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhA-0000000CFt8-3piv;
	Wed, 16 Dec 2026 03:28:48 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfh7-0000000CFsk-2RCB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:28:46 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8b2f59de176so990494b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391725; x=1797996525; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
        b=y7iBKCRIA7I5vhFCmT7TyXDZRKPp7LB4tEG+L0sXcjezts8QvGWHP8Kv2CVZ9NdHeG
         5zaCV68SQnRpp14tA+iSzD4jMJTR3MN6hOnDlCkJ690grklDdjiqNmFWJVQ3K4ysG+bT
         Qg/MWal/Te6zQkpMTYGQg8U8f/GxHF/0JTkDKefh1wQY1ZwHaK2wK2iN0OplLV5AQv/+
         9oJiK2tWxLDmBmukbf5uGbXTqG8ADigwtnKc9PVy6bgoFl77IJpF/36Nu1CAWHp52baZ
         uW4thI8sx+dwx7OaeqL2WIz/wkCf7uKWguBPrQSRW2GD2utGmzuHmWp3P8a0AsJ3jAtY
         i66Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391725; x=1797996525;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeOWK4vIPcwlHBemX5voBMiMiWl5E3HikMGiCq9Ndxk=;
        b=Uo9UsmRj6rFm5qwHBuv9jUFDs0wyIC6OV0ZTpKwOasttYdhAgn6xU2RcfyJiQpM+/M
         S3ny5oPc6ADDPNyLqhN/vN3GLEHgQLNc7arW9zzlUS9ugINCpp3nCN5DGAY4xOO5JGwk
         wAwkxNu7Oa14kZObVgkBPjhLm9RA/v5zEzknCHDvb8dh4CkZ39eaIMj66a+shsa7J60W
         3Z7VAAXP6alVGa7J7GSB8wJL5GOK+ZPYTCR5QkTPFNxn+4O3W7cmneNrOcx/x263WQjb
         UYm4Sr0NNJSJbgHjcfDiIWkWbhkalUS4N/WqL7Kx5VMmZpn8H0dCaS4bgVu23soXLmV5
         z6Ew==
X-Forwarded-Encrypted: i=1; AL+hErFxkTfqN4JqKRzisuQfxLPtrUqXctEnIm+eN5TfMFaG4sfCEw8j7Kmzqn97uvxah/bClxVXuQ0rPtmE2IgqK8Ho@lists.infradead.org
X-Gm-Message-State: AB4q+uFDALbDIGRiqTZGUY6S5gMmB8Eafzs23mAhuYhbDpzMTKCGkVVZ
	bls4IPR5PRUBrALy0Y4hXC18aUNyoKBCZsV9T3HeN0j5sgeS2lT+9a8E
X-Gm-Gg: AZFdTZc+SB1vT/smyBiS1C8L4SvoIuxVf7EQCVUILBz2dV7biUBOpuekPt79aLgiQvl
	r9Ux2cB5/j9k9DSiGMUNVY6aF0teuIvdKs1I4adoqtwl0M5gir4KBec/yv90nw3/aMr03+pKGl7
	zSFX3xsto0bwzfYxPoUfH9pMpx/IIffFMF5mbhBe1Q0ZZyZn3hl1Wr6OWFxUJmaNZeOpJ5vSrqU
	ejn9sv3wfh+H+RrhIQfjsMon8iVkAlRWI8F6HHB6i/fKgjl7lX2vSBHyqgbQZLaCsJqV6locvTa
	XzyYuQh91m0zCSof8hGVd6awN0x2VYbOeycX6pPcDbgm6Us/XNp3OAhst9gX83oUFTPff3Zh7Hp
	8CVlvdmNR+MZTwgxfQuvUTOJhcb1W37F8E7jAgU05oXfJTg8cfoSOJ5T9zlc9JY20S5wOx0FSj5
	RJUQvBMF+zSrqkbOzNtECP90QTQjKv0byTGE+opB7Ir8Uy698pN4SAMCePedgfN5EXyV8bgDf6X
	u3XDy7i40wPUyB31e7aAn9I4Lv78nT3B8WEmqd70jDt6PUSXWBJueZLlC8hAzKwnF10AhA612+m
	8537eE1hW2Z5ta67k+GTqXs6/CUWaV7Koh2QE9Uiss/fLuQKUknGt3Mk0KRrAsH/bUTW
X-Received: by 2002:a05:6a00:194b:b0:8e3:beab:f56e with SMTP id d2e1a72fcca58-8f0a3fc80f8mr752314b3a.37.1797391724600;
        Tue, 15 Dec 2026 19:28:44 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:44 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1 0/2] ASPEED AST2600 SWVIC mailbox support
Date: Wed, 16 Dec 2026 08:58:16 +0530
Message-ID: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_192845_622163_5824EFC1 
X-CRM114-Status: GOOD (  11.42  )
X-Spam-Score: -1.9 (-)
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

The AST2600 software interrupt controller (SWVIC) provides fifteen
bidirectional doorbells between the Cortex-A7 and Cortex-M3. It has
no payload buffer or separate transmit-completion interrupt. The
receiver clears the pending bit, which lets the mailbox framework
detect completion by polling. Clients can use the doorbells without
accessing the controller registers directly.

The aspeed-g6.dtsi node and the SSP remoteproc consumer will follow
in a separate series.

On Linux 7.4-rc6, the prior revision passed ARM and ARM64 COMPILE_TEST
driver-object builds with W=1. The binding and compiled example
passed targeted schema validation. The final driver edits are
pending build verification.

A separate B650D4U lab implementation on AST2600 A3 verified both
directions of channels 0 and 1 (GIC SPIs 182 and 183).

AI assisted with driver revisions and patch text. The submitter ran the hardware tests.

Prasanth Kumar Padarthi (2):
  dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
  mailbox: Add ASPEED AST2600 SWVIC driver

 .../mailbox/aspeed,ast2600-swvic.yaml         |  63 +++++++
 drivers/mailbox/Kconfig                       |  12 ++
 drivers/mailbox/Makefile                      |   1 +
 drivers/mailbox/aspeed-swvic.c                | 168 ++++++++++++++++++
 4 files changed, 244 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
 create mode 100644 drivers/mailbox/aspeed-swvic.c


base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.47.3


