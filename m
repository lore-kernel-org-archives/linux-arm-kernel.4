Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADA3606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AyxS27wH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZxITZ6A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W573m/Qr/od5ZnEPoFcSCmRhV2byaQqU8FClp6RJQ0U=; b=AyxS27wHCQOr2g
	BhL95sNgcStWjz0Xy/84b+VjXwN+E6cKBaIYbE+nlg4wHo467ASvoWzDiHGuEe2apYTNSDcCqH50i
	t9tepqHx2eko03WOy7hSN3ttQbtjEilHkAOrkJHI1OilvnxE6Rq4XFmOmacQ5kStPCIuJruA1a96r
	cjr04FYOUqKpmuVlaJGGVPhtYI0wTnNjmJm6jVP8sNGOSRZChmvSkYpCzpZBNvcV0QVyCEn6lwXsd
	5PaLMef2zl/0BWmg5l0XqjLEw4PV4SrjhMnV8t2JOYwpE+Ax3nyhFQHtDMYsVgBYntGW6X4MI3lyT
	AupBKlIpnuPhTcwy9UTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0L-00000005eKP-3I2A;
	Sun, 13 Dec 2026 20:17:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzd-00000005dwc-0VnB
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F04C6021D;
	Sun, 13 Dec 2026 20:16:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1B91F01562;
	Sun, 13 Dec 2026 20:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192984;
	bh=W573m/Qr/od5ZnEPoFcSCmRhV2byaQqU8FClp6RJQ0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MZxITZ6AMWUqX5wLGV8TUNKswJRLECCyY1dAwd8QiE2xz/DuneQXS83FSlVTz9FIb
	 pHba6iEZzj+hIsK6XA1TzW4RoisHxgVxTicBT9SMQ39Gzkw4xv4ISJErt0yTn+AqOK
	 v5AwLGnOjoe17x3W6YodeF+pGgBiG9msmwBk8StW/e3Qt63OtDVoU3nRPxfCEGzfHH
	 nVvtLZSZfWEkb5a77wXvcMeJ+ip0Y8omOlfSRftdbvJD5yuv/zF5neq58Ol+x8dWVv
	 wOD8QT1HMeMRwH7/307bnh6lJ2vwZnBJ6cvqje8wZ24Gm23+WHea5pJiw4sG+XkkKZ
	 wyJIXk47vZ1WQ==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	maz@kernel.org,
	oupton@kernel.org,
	joey.gouly@arm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	anshuman.khandual@arm.com,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: Use symbolic constants for the ccmp NZCV immediates
Date: Sun, 13 Dec 2026 20:15:33 +0000
Message-ID: <179717356342.1224812.15581201049677870613.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127084101.295792-1-fuad.tabba@linux.dev>
References: <20261127084101.295792-1-fuad.tabba@linux.dev>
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

On Fri, 27 Nov 2026 08:41:01 +0000, Fuad Tabba wrote:
> The ccmp instructions in the EL2 setup code, reset_pmuserenr_el0 and
> the hyp vectors give the flags to set when their condition fails as a
> raw NZCV immediate, #4 or #8. Which condition that leaves true for the
> branch that follows has to be worked out from the pseudocode each time.
> 
> Define CCMP_NZCV_EQ and CCMP_NZCV_LT from the PSR bits, named for the
> condition each leaves true, and pass those instead.
> 
> [...]

Applied to arm64 (for-next/insn), thanks!

[1/1] arm64: Use symbolic constants for the ccmp NZCV immediates
      https://git.kernel.org/arm64/c/6e01c589890a

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

