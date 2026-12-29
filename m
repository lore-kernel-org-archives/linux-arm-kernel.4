Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EE4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 06:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qUlxUqpF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m89ZzoCw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hBWuE1UTH0GlIqJFeLfL0x1eVBc3bUXvr9qN6iviy5M=; b=qUlxUqpFJy56m/PH99HyA0ySMG
	szSXXDFYNzQRPJPPhtydX3M0bTEElLrbAPm0C0ake0i5o1w5qKsJneu34FvfQ8NpOKlhrLBD7rv6i
	kshQl41cHGVtJqL0kNT6OtjLMkAXLearTlBhLdU6zk4bZpQe6Ux6WS03YKFiuJ+As0VlvzH58i2P3
	Fllzp8/40ZE68fNuT9SlWU6OSIQsqh4X24hoSy2E+8CX0Qv0BJoQlyRl04dZpHe3o2LwtkZ1gMXUL
	kBwrYR/z10oPgxhj2YFyQ7gioAjigjZqvomX4UDbTvC7LCMADmFXZVUL8Ik46+Xkxs8LmFsXD2701
	CTLugq1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQG0-00000003S1U-0pLb;
	Tue, 29 Dec 2026 06:00:24 +0000
Received: from mail-oo1-xc31.google.com ([2607:f8b0:4864:20::c31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQFx-00000003S0o-0Nv6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 06:00:22 +0000
Received: by mail-oo1-xc31.google.com with SMTP id 006d021491bc7-71e022635e7so2982923eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 22:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524019; x=1799128819; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hBWuE1UTH0GlIqJFeLfL0x1eVBc3bUXvr9qN6iviy5M=;
        b=m89ZzoCwnwhxf5CYzIBuJwXV/paf9JvwcfLTHv2KTDSqWv2UUEn49zX8+B2wgyHDio
         c1c4j5yJn7r1YZ+Fxjvi4nZ1962GPdJyWCNX91tHYYdTcXsL9cx8R4tsTCkXGJZ/qRhF
         +EEnYqb+wfArkBCTjusfV/E0ZHBmUrDZhxkV73etMEd8LnjesL+gut/gVd2iEWVQCtYb
         njRzYmgF4I79GVrYJUyuv7pkcAb7Tye8IgnrGgGSGgb1eVLNK50wBwH3tBl2el+dLUOZ
         U3oVYWfE5Z7eWHJocAO3KU4+cahagjM96H1+PDyCyREVu9DY66lOVsnkF+/BGYR8WVRS
         k57A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524019; x=1799128819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hBWuE1UTH0GlIqJFeLfL0x1eVBc3bUXvr9qN6iviy5M=;
        b=OvCTMw6aqlYYuli44y9830rS3YBIGBn/hXxeH0ORkjKOYHGgV+vwXL/eU1XXwZ6tqg
         +fgE0mxutcjDJkrGIIM8Coeq9Wi9os3+AglUqzfyVesQSArJ0ytvhwLRDY0/xAaaGbrb
         prJkiQ9cMMonIBCMNNmi7/5QPCmkHtJ28ZM29DUKt2RFPivlWVqAxP89FIf1lNU8p4EL
         jtnFCrc+o2Yh5gXrqUIyI9B3SKbp2BK82QCEyKliaDueijsL749z85ZnQ4SYcWx/Wk/4
         QBCQcFjn4L4A0Cegnb59l9N3SkpMu6isJlbcGT11m9vDVOUEVmoCbBWaW/sy173G5WdH
         td9w==
X-Forwarded-Encrypted: i=1; AL+hErHv23+/MKqw8yiU+coD59bFFA08miaH7i44FRk5NoY201SpihbJl+Dq9v9fSr7c02EHvEgLuRhcUAaoNubrENQD@lists.infradead.org
X-Gm-Message-State: AB4q+uH/A8WYc1AG12N4wlqBhI6d5sh4biP+LxFJshFQwiv8HVpfShgT
	TQVD2lTqb8KgWH271ZbhevUiTjD1Xw1GRWTw/0RPFHDi0ywxsHWF92F43j7u/A==
X-Gm-Gg: AZFdTZcCyd4DO7jlxcb9z2ViKC7IISGMvdoR0e0d3BRbbOOQi9nSV63CWUDgIiU+9OR
	Pen0MA0DqP8CIUOrZkCU76YT24AkWLjmyUMWbSwsV16O5o0E1k4w6cUiYhc2jbnnjlpQynSbM1f
	mo+OwKpIse2d9Kr/aNJtXkNDCNJOjkLWed9pH86Nl99gMbzRRK7XuqTRG4W76TGg+lSSgwps0ZG
	LyM3hHiWrsys1g0gnshj6L6eo7HvIVE2LO/O5PZgMCM6lJxxqZig//xhaopoN9/KDs34fbA36Jn
	nvMqLha4su1VfarhBvr/dXmrdd5RknwwUIqalfYflcNQiY3qaEBgMoEv40stKGsarGL9dQ597hE
	e/YRiI/pItyJ9ffNbLe9HDCVB7TtZwRZQa6wqFnpDTzWuOxRubTa5hlluRskkWwwyXAxhjY8lb5
	TkZDzcasYawRJMnoArf5pCm6iML6eW5RO30BQ0HHcCd6/HzhST0wGxQqO2HObH9yIMxTAKuKVJH
	2QG6flAeFTHNSoYXewHtV7ug07r/3UkZAfDynyFE7Ka9s4F2J1cEHdXfguXnsxBLzB/Gf5kTzGC
	YsiRk8JxE2y6Vqtk6ixADenSOzP65I51yaDojn1Yu6EmamCgVpfjfqhA2+ItvWk96zvg7kYMgdv
	9K7XYffHL+DBstHqYB6K/W2h/v6jOqFjZPzT3SfK07JLYx4gbMuOQDr7yg4ciKIhaUip9ZZ86Pl
	213uXrTapnQYrq
X-Received: by 2002:a05:6820:2906:b0:714:b1a7:fc04 with SMTP id 006d021491bc7-73ac8b1106fmr17490090eaf.86.1798524019400;
        Mon, 28 Dec 2026 22:00:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:18 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/4] mfd: Do not leave handlers installed after a failed probe
Date: Tue, 29 Dec 2026 05:56:20 +0000
Message-ID: <20261229060013.3907266-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_220021_161368_4FC4E000 
X-CRM114-Status: UNSURE (   9.09  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Four MFD drivers return an error from probe() with a handler still
installed: an interrupt handler (tc3589x, db8500-prcmu) or the power-off
and restart handlers (ntxec, rn5t618). The handler then uses data that
devm has already freed, or code of an unloaded module.

The patches do not depend on each other.

An LLM helped write this letter and the reproduction tests, and run
the tests.

Patches 1, 3 and 4 were tested on next-20261221 with KASAN, on the QEMU
arm "virt" machine with test-only fake I2C devices. Patch 2 is
compile-tested only, because the driver needs a db8500 SoC. Nothing was
tested on real hardware.

Yuho Choi (4):
  mfd: tc3589x: Free the interrupt on probe failure and remove
  mfd: db8500-prcmu: Free the interrupt when the probe fails
  mfd: ntxec: Register the restart handler after the subdevices
  mfd: rn5t618: Set up the IRQ before the power-off and restart handlers

 drivers/mfd/db8500-prcmu.c |  9 ++++-----
 drivers/mfd/ntxec.c        | 18 ++++++++++--------
 drivers/mfd/rn5t618.c      |  6 +++++-
 drivers/mfd/tc3589x.c      | 11 +++++------
 4 files changed, 24 insertions(+), 20 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1


