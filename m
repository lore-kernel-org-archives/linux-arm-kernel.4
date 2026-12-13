Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025C4606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NKfFzDW/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9vRQpKe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4UfrEOxzjfs3/Dk34IqbZfleRpufMf77fPKci2LBj8s=; b=NKfFzDW/gXf57r
	PjOJse8wAK6lCbAk3wrglD4kR1d/Fk9HL/vFqUYjridofPvn6ENfmbVqg2JeugGEem3zmqYT8ez0x
	syL8gnKH+gV7qzjUUZX5SxfMelUjD+6qAjHSsGpKLmCQG065qWKRZ4n7hGd16BkYAqHJLzL+jKJjK
	xE4/oUjWHcISRtpl5Dj0PhMgevUdlIACXXv7K4zQCGj6h3K/pQrwmz47QxujrwGKyeWpO0Rm99wcY
	bVG5SKAbJM3rSE0DqKXHFoPA2gsY23Cm2ZiXy6P0f7AMYre1LYViUwMgGkqRh6ao8u/NN+eT/3Rt5
	Ed2JwJqUlmTiua4jXifg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXw-00000004xmj-46qF;
	Sun, 13 Dec 2026 13:23:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXq-00000004xiO-3OAl
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9DDE560E88;
	Sun, 13 Dec 2026 13:23:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58301F01562;
	Sun, 13 Dec 2026 13:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168197;
	bh=4UfrEOxzjfs3/Dk34IqbZfleRpufMf77fPKci2LBj8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I9vRQpKeaNPaXZK7k3wPBXLTnzzitDtHSmsnwS4PFdW183ywr3Bc7MeX6UgGx5QeX
	 6tF/YVCkI3nHaDJbPiEiAUQJ6o483nMnR3MXJOv90czDLNlLGEAtbuCHj7JC2suyHQ
	 Ner6wauzEC0lGbszhoE0L8cX7Y5W7m53igM0psteW8m9r9koVW1XACCA71eBDkY/U2
	 k3qhKrdDIaB5cKdX5CV9njPql25tFVmLhPxX8PfpGfPQsBU8hQxRkV9bIJ8T850YWy
	 8FD4EaQifqolnizHqR0GnnQ6ZtlF3i6b4ZWevERgOsjZ2dmT3qigZe1bCLRmiDiNsR
	 ebpEdK2pdD++w==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2 00/11] kselftest/arm64: Add coverage of interactions with KVM to fp-stress
Date: Sun, 13 Dec 2026 13:22:37 +0000
Message-ID: <179710104258.2795047.9674963313956268958.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org>
References: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org>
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

On Thu, 05 Nov 2026 14:01:13 +0000, Mark Brown wrote:
> Presently we don't have any automatic stress testing for the handling of
> floating point save and restore with KVM, nor it's interaction with the
> host's management of the floating point registers.  The majority of the
> focused stress testing has been done by running the existing fp-stress
> selftest on the host, starting a guest and then running fp-stress in
> there too but this has been a manual process rather than something done
> as a matter of routine by CI.
> 
> [...]

Applied first seven to arm64 (for-next/selftests), thanks!

I think kvm already has selftests with a harness for running guest code,
so it feels like we should probably leverage that for the actual
fp-stress extensions. It would be good to hear from the KVM folks (esp
Fuad), either way.

[01/11] kselftest/arm64: Factor Linux syscalls out of asm-utils.S
        https://git.kernel.org/arm64/c/1742b1d3b8b9
[02/11] kselftest/arm64: Factor shared signal handlers out of fp-stress loads
        https://git.kernel.org/arm64/c/359dd9b5ae56
[03/11] kselftest/arm64: Move exit calls out of fp-stress loads
        https://git.kernel.org/arm64/c/4e9670f41353
[04/11] kselftest/arm64: Use exit_error() rather than SIGABRT in fp-stress
        https://git.kernel.org/arm64/c/84c531d0ff57
[05/11] kselftest/arm64: Exit with an error code on data mismatches in fp-stress
        https://git.kernel.org/arm64/c/c96ff99660ad
[06/11] kselftest/arm64: Factor startup code out of fp-stress load programs
        https://git.kernel.org/arm64/c/35a53ed99998
[07/11] kselftest/arm64: Remove the sched_yield()s from the fp-stress loads
        https://git.kernel.org/arm64/c/fffa25ef7a11

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

