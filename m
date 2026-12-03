Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DE2606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 05:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VQ8U4dtf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tq2C3/Ee
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WuDn6Jfl866fzNs8aUedC8EuP90C9Isxeh/VadIci54=; b=VQ8U4dtfXKa0xr
	whWM9vJWZZt4rwtrR+rxJttJTFWqquz3EE6x8QJc8FcWcJrcf0HFoauxMJM9dggPPQjAVLSVRpAvc
	vJnV1nPBaMZN28YcxFeC88G5S/uWDSqLKoZRxtm6nFdIGv1enoy30qZetBV/rDLspcqBWaxaVNYob
	UKwYtolYANJgfDCFaAjiefTtaUWEZ42YJzbhTBlhnCl3NBXD44PR8KaoUYMHpT/MX+0AB3J3R8fNV
	iI+o9H2PCoDM0oMOv3ety2n3qZoa/3fz/0Ci4EQkja/CHLwLuF/8f6x5s21feZxsHuZiiNgbhD1FT
	TMhefKIAvHe2z0STd/Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzqn-0000000Ddv4-40CC;
	Thu, 03 Dec 2026 05:59:25 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzql-0000000DduQ-2DRT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 05:59:24 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so8516955b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 21:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796277562; x=1796882362; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WuDn6Jfl866fzNs8aUedC8EuP90C9Isxeh/VadIci54=;
        b=tq2C3/EekgHq3hN21CXUyR24SYakcDysUrGjxcou/ii9XolU4/Yd5Lo6fct+BHs+9+
         MRrKfklLB98FSnGyMCKV7fzO4KtpHnGKTa6hne01vdTKC/LsqijawGz4k/rWJeTUBWME
         hIO8GHNpe/5aILBNla+XhMYFijEXVJGa5Oj623okKAJQi8Hg/3gAs9Oj7poFGwpxwWqe
         5RhfTwXpslayuhCH8EFTXpGn3bBkpXnh6vhfdweSrHb6d7ODhfQDigMveyZ28K4cfX/g
         qLb8n2xcHAucEUlfjHuoehdBvXRdxVYxkw5OJ9SXhrHb4UlfJwDunyZCXpH2Zyh3hPrj
         WmzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277562; x=1796882362;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WuDn6Jfl866fzNs8aUedC8EuP90C9Isxeh/VadIci54=;
        b=UtMOD0kwQZwCp9GLUvPzbLQTP7mkUVijMaWAUWeJuZla5/9sDIWFCBM7EadfEc0LB7
         H/IzpgmFknKgErGD/QqzfGQLoy8DNas97bTvjYHYEFj3/THI1CFyEIVgdeq27mQPGcEK
         zfAagseGRkd/J7SPgYtZZWSQmcO6CPjQXUBo/5EWr+BPw2NqOsW9kRZwNNsvbXl4EUxP
         /UdklaS75Ddjk4vDSwGh9ttdfZNg0jjZP0PYhPSqib42PmWaHacSWF4K2As7+zGEvUA6
         VaMnrg76ZaXDZMRecW7rIPpS+Gogv3N1L48PERsJaxbUWulC0E7n4MhRgOMd3gueCtKN
         3Wpg==
X-Gm-Message-State: APuU4Z8q3ggonHS24VzDAmArphu1BJJlVPUNV2JvFDtQ5VDWa3spAkV5
	mzVdG8TOsjmSVT9qvTnsxSEHLUkwRbHEGKNrr64kd9x3XMguv83N2i38LPO8oeHh
X-Gm-Gg: AZFdTZcWAcdSHYinDi3KhyUe6ofcJoYBCtLuBImrcsrPLupR2WSdTUbemvyfsazmVcB
	KxTji1N59zqIZ8OhWNcFNoWViLsCJ7FlpOca/+PfF4N+utiBDmZGFXKe7AhPLehnQceU22sfPNO
	8HVJs7AuuXwu3SOIOMwABO3BMVifaFFIfsVv5pUpyaFNPGEJorBODsfwogcHBdqDQVYbXuWPAXM
	eBkNxD3EmI3yH/temIRGf52StfLrOzFiR+Spg1ukLKtECWxEuhcjDwQWLh1Nhjr2wH031+dZHBm
	DCM9yLWkSweqQjtzIQfyp7Fwu/nSMPr34QzzACUtUkDPDOqLT1ZWx1qIJ14E8ilEjRNqaVLOHGq
	6cgZI0fWzXkqfVAHfaDANjUBctTB/8huDIkIzbS3uniewBAU3jflJhtP94b1L1zofTer74nVr98
	I/mNclQ0rO6tZsl8vlAHK0JPzZyd5vnXVelG6845gZtjwEOyAS4wk+AyYtUYu5BkpdCuGH0RV+m
	KP2bm2p3NWhowKCGypFExaMv19Ah5VVGyYzxjFPn9kq+Cg4kHbA78PP6VrwxEJPFBJPtVyAjdWm
	cTESacMBW9LfJY+al5WmLmd1TBbwDbs66Q==
X-Received: by 2002:a05:6a21:66c7:b0:400:3d5a:46c3 with SMTP id adf61e73a8af0-4014ea4c3b3mr39035022637.70.1796277562037;
        Wed, 02 Dec 2026 21:59:22 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4c43bsm22517821b3a.26.2026.12.02.21.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:59:21 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Jinjie Ruan <ruanjinjie@huawei.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>
Subject: Re: [PATCH v3 00/44] arm64: Add support for FEAT_NMI
Date: Thu,  3 Dec 2026 13:59:16 +0800
Message-Id: <20261203055916.44468-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <a702eb19-376d-41ad-8171-0bcbbb8d79cc@huawei.com>
References: <a702eb19-376d-41ad-8171-0bcbbb8d79cc@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_215923_567049_1CC67040 
X-CRM114-Status: UNSURE (   8.83  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The main purpose of introducing SDEI-NMI was to solve the performance
issue of pseudo-NMI, right? If both SDEI-NMI and pseudo-NMI are
enabled, the performance actually drops — so what's the point of
enabling both? We might as well just keep pseudo-NMI.

We turned off pseudo-NMI for performance and switched to SDEI-NMI,
but in this case ordinary interrupts (SPI or PPI, e.g. perf and
watchdog) can no longer be converted to NMI via request_nmi().

