Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1C660A261F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M1xkJLLs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epAkMHi9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tcd3NS26dYZl7MTwBl875bSQP0w47RiHtQHRzXXRHeE=; b=M1xkJLLsCPg3v1
	0OxASqnwg3qE167b4HGTAdLUwCD5TidbD2cUkKRw6AnS5ULGlp8ysT4LuJ8VDRvB3TIMQntD0hgPO
	ezQLpxmmZzw3rWcXNTkUfizHA9DFtZTMElVlbB9eHSvw/0Smr7Elt/gmrs360jWdIfCOJQTCqLEWe
	zVHRCTv4uX5DPpATIGdpo0bJCrBvgWZR7yYfqSByA2kSILKbrzAVhJjgmc6MXchtKPInbKEz4pxV6
	oc7gCDxSiMmxNE6vcDCQmzAkAJ0Xd+pSpSe8UpVnFCzZs+0R66UGqiNz2g+S/MMozMk0/vvx10dfA
	wwTTNFIXzkgMoaMsnm2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCIt-0000000FjAj-3nJX;
	Thu, 03 Dec 2026 19:17:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCIs-0000000Fj9z-1lLb
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:17:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20AA040294;
	Thu,  3 Dec 2026 19:17:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5C221F000CE;
	Thu,  3 Dec 2026 19:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325433;
	bh=tcd3NS26dYZl7MTwBl875bSQP0w47RiHtQHRzXXRHeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=epAkMHi9gE7rt9n+wlxumjMpCHbkZTquUx80uAv85zi7Yqi5LxTXZbw2Y9u0CEiZo
	 0kSSo35uY58ByjSM+w5xfs1+xV2MmXVR1EaLetyZ1sloSmqgB5TNpVnAwzb+0rsYAM
	 l/2v/4Qwjf21THSybP4AvNPzpQqL3hGogkDC3BoTPzbINja9HsI0k99xoEQz/qlvuO
	 qSgTu5TahZZbO5/l3Qk3xXzU3UgaAIvURqYKwCp8kEaGomrf0Yt9N8TvSCngVvE8Mp
	 IWKbF13GbJIIl1LiSoYWRhWNu0kXGbJ4e+6xAMleYfh8R6NZOqVjr7C/TLC97H+1yg
	 Dz2GQl3gcO4hw==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Sebastian Ott <sebott@redhat.com>
Subject: Re: [PATCH v10 0/3] KVM: selftests: arm64: Improve diagnostics from set_id_regs
Date: Thu,  3 Dec 2026 11:17:08 -0800
Message-ID: <179632542464.3552036.15136577810911581258.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105-kvm-arm64-set-id-regs-aarch64-v10-0-d5a6aba69d19@kernel.org>
References: <20261105-kvm-arm64-set-id-regs-aarch64-v10-0-d5a6aba69d19@kernel.org>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 05 Nov 2026 11:47:18 +0000, Mark Brown wrote:
> While debugging issues related to aarch64 only systems I ran into
> speedbumps due to the lack of detail in the results reported when the
> guest register read and reset value preservation tests were run, they
> generated an immediately fatal assert without indicating which register
> was being tested. Update these tests to non-fatally report a standard
> kselftest result per register, making it much easier to see what the
> problem being reported is.
> 
> [...]

Applied to next, thanks!

[1/3] KVM: selftests: arm64: Report set_id_reg reads of test registers as tests
      https://git.kernel.org/kvmarm/kvmarm/c/dce6b987cd12
[2/3] KVM: selftests: arm64: Report register reset tests individually
      https://git.kernel.org/kvmarm/kvmarm/c/3ce2c97cae1d
[3/3] KVM: selftests: arm64: Make set_id_regs bitfield validity checks non-fatal
      https://git.kernel.org/kvmarm/kvmarm/c/62927ea99e33

--
Best,
Oliver

