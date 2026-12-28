Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4A6606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 13:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yd1YRlM7;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NqJp1IHL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KQDWvcc/Ny72/X51C7SmQZo3PXrX8xT3NfqS25noADw=; b=yd1YRlM75m871h
	QFrU80ISv/rIlUmYjx0/KOv0ObKphCE8lkKnz6hBjJCLEyfxi2arsstEaJ/PF0S1lAoRXVFysyBGN
	JTSKmMbwU2ZW3+WARZw4G+GoPID3Xz2KL2W6PkElLPfkSpu7Ej/q8qswWPsOdNbeAUypoh1Q3OEi3
	T30GYiWG9E0BBQE9bvzo1GDqQ0kkClPtvZcB9d53ccWe74wz417JIxwBtZKMl6Nm42XeziPZmu4QR
	oeiX3OzG2tqH+ItWT0bVooIMGYfqRJ4K2KPEazptjCjCrsLQ6ogKAUDl8AqJCJHW/826F0yzkwYtn
	9sJCaHUoTmFXM0uUw1UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAU5-00000002ILL-0b7I;
	Mon, 28 Dec 2026 13:09:53 +0000
Received: from out-88.mta1.migadu.com ([2001:41d0:203:375::58])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAU1-00000002IHH-40Uj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 13:09:51 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=fOdlrvSN4+H0GNct24esLziD54yusnleKpUsU4Ew9jk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798463384; v=1; x=1799068184;
 b=NqJp1IHL3nN81RxxpUx5fWz132cMfNIjQe2wR0nepWcgquOijHFu+ZM2KhI/6ONgRkUyKRaM
 DCoATRD+J65l95Pysoq1m81gC6nGDezBrn8Uvvuj7vISTmnXPflSlIpKcZ1Z32QMHQ05uwt5OJW
 Yth3/ygLXe4m5l3vso/OWFR4=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id d0ba5adba78908be;
	Mon, 28 Dec 2026 13:09:44 +0000
X-Mizu-Trace-ID: d0ba5adba78908be
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org
Cc: x86@kernel.org,
	linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	mark.rutland@arm.com,
	nathan@kernel.org,
	nsc@kernel.org,
	herbert@gondor.apana.org.au,
	mbenes@suse.cz,
	pmladek@suse.com
Subject: Re: [PATCH v5 16/22] objtool/klp: Add arm64 support for prefix/PFE detection
Date: Mon, 28 Dec 2026 05:09:33 -0800
Message-ID: <20261228130933.93874-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ce2b335e152b37fe79f5d48cb65e00e363736141.1797232818.git.jpoimboe@kernel.org>
References: <ce2b335e152b37fe79f5d48cb65e00e363736141.1797232818.git.jpoimboe@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_050950_138026_0524F0CF 
X-CRM114-Status: GOOD (  12.03  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Josh,

On Sun, Dec 13, 2026 at 11:28:31PM -0800, Josh Poimboeuf wrote:
> Add arm64 support for detecting prefixed areas before functions (for
> kCFI or ftrace with call ops), and __patchable_function_entries (for
> ftrace with call ops or args).

While preparing the LoongArch klp-build v5 series [1], I found that klp
diff rejects every changed function on LoongArch, and that arm64 has the
same problem.  It only looks for ftrace call sites in __mcount_loc, but
both architectures record them in __patchable_function_entries.

I've sent the fix separately, now at v4 [2].  It applies on top of this
v5, and also fixes three other issues which Sashiko reported on this
patch:

  - A single PFE offset per object drops PFE entries when some functions
    start with BTI C and others don't (patch 1).

  - R_NONE relocations and null symbols can match an undefined function
    (patch 2).

  - read_pfe_offset() can fail on an object without changed functions
    (patch 4).

Could you take a look when you split and repost the arm64 series?
Patches 1 and 2 fix this patch directly, so feel free to fold them in.
Patch 4 fixes the call site lookup, and is needed because the check is
already in tip objtool/core.  The series also adds arm64 tests for these
cases.

If it's easier for you, I can rebase it on your next version.

[1] https://lore.kernel.org/all/20261215141916.16384-1-dongtai.guo@linux.dev/
[2] https://lore.kernel.org/all/20261228125043.92863-1-dongtai.guo@linux.dev/

Thanks,
George

