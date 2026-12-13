Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660A3606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FtUu6Kjh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBxBL578
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uKH7dmB47Wex9quxsQPkPX8A8wMjGm3b9Ht1xN3Ld64=; b=FtUu6KjhvizKoH
	3BI4HU2ugJPAkmLI9HBjXJf/XXG8Am3r2rrK/ud8v/P10X87I8OgC3KKaxv5RvcQ5TYHUXpJyRNSh
	1v8/9uYbIYrdTZb/OWoxO6oxbgmt2qJbIHEyVUMDCa5E2QTXjPujkIMu+vLSenxrliTBfEhf+WjsI
	d2n3nxlUA35Z1eDRLcsvTPkSkGO2X4c+R121F9HIODgET7r3xtdGvxizpHqOakdNPr7dDu76QKyRi
	/v4daZ1cfTN/b97eNWFs1z4fgXi93ZrKhAWiZmi77qh6uU8b8Pv/Ca8+OMcSmUvmx2aMrd5uFFgmV
	56Dy0hy+5qNi/ZaWnRyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzL-00000005do2-2nDC;
	Sun, 13 Dec 2026 20:16:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzK-00000005dnu-3r9z
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1638B6021D;
	Sun, 13 Dec 2026 20:16:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 844F61F00936;
	Sun, 13 Dec 2026 20:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192965;
	bh=uKH7dmB47Wex9quxsQPkPX8A8wMjGm3b9Ht1xN3Ld64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UBxBL578UHCQWWDyDsX7N6eL9QFElA6sib5KsPNH2qpNZRyD9UZMEuDqWF8ohrFjy
	 ye6KjapZSeHWPRywy1Ba3a87ipNXlvUH/G5wo+0tIjdwp4fhE98pCqwSgOdyCoGwvI
	 iuk0jM/mWAhcLPV3quXBzm/2PMw+1cRDndWXrFUJNugMZJVgXXUxsSLEk5yPOe4V7G
	 8zXO+bllEvSnqjiC/g2Lv47LqH/uVcdSY2O2umiq1xgWDvm8f8GQygHXmX8o1sqbnY
	 8vqb0HlsRxdp47PyyumFQ3VbDHUrhKuiFQqYb28dP1uujNx2FnaFDERoYkFumeoDrL
	 wx3+5fcaNNkYQ==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Ada Couprie Diaz <ada.coupriediaz@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Barry Song <baohua@kernel.org>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Xu Kuohai <xukuohai@huaweicloud.com>,
	Lucas Wei <lucaswei@google.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>
Subject: Re: [PATCH v2 0/4] arm64: insn: fix sysreg encodings, simplify dependent code
Date: Sun, 13 Dec 2026 20:15:27 +0000
Message-ID: <179717785837.1312739.4771799855106149578.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207175651.254449-1-ada.coupriediaz@arm.com>
References: <20261207175651.254449-1-ada.coupriediaz@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 17:56:47 +0000, Ada Couprie Diaz wrote:
> This series cleans up errors and duplication in the system register
> encodings used in the insn framework, coming out of the discussion in [0].
> See [v1] cover letter for more details.
> 
> This is a small v2 rebasing on for-next/sysreg and the small fixes
> pointed out by Vladimir.
> 
> [...]

Applied to arm64 (for-next/sysregs), thanks!

[1/4] arm64: sysreg: generate TPIDR, SP and DAIF encodings
      https://git.kernel.org/arm64/c/fd27e0b4073f
[2/4] arm64: insn: fix system register inconsistencies
      https://git.kernel.org/arm64/c/12c0bf419a9d
[3/4] arm64: insn: operate on MSR/MRS sysreg field via defines
      https://git.kernel.org/arm64/c/cf31c887b6f8
[4/4] arm64: insn: clean-up sysregs handling
      https://git.kernel.org/arm64/c/327f7efad66e

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

