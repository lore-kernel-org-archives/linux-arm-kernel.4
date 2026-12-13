Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304D2606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LVeDBSi5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFCn1DP5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8P5o9iP8X+1Smb+r+o3KRaLYp0OtulWzvMpH05bX2l0=; b=LVeDBSi5XrS465
	TT2yI12R0mycQTaWiFx9FdMSYRBt2Lvxb4qsa6h2MtnwEemdvPyNwwP00soWymfT1EbOF/xrs511b
	vt9976QzYFuaVZp4vRJwMXy5mBu7urEkfoWmUpLRkU1mQePo/itg304J6wQxBsR1uNZsqZLubCh01
	PT80e/cN/Gz5Kcndnfb+n/ixjxb6nG1A1TdUya+agEoG4Ztjzfcsg0q4MjrCHjoMbY4Bclq1HXFRp
	bVqVsnFR72BgBpBLe1xCioK3Q8380xbmEMvV4qmYvWFUmAlEDKm7gFhIgWY62kfKYeBBHVrEcr2JA
	k18doLVQDoSSHACAskWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0Q-00000005eVy-1K2q;
	Sun, 13 Dec 2026 20:17:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq07-00000005eFj-2ew5
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 655C0403D0;
	Sun, 13 Dec 2026 20:16:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F13B91F01569;
	Sun, 13 Dec 2026 20:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193015;
	bh=8P5o9iP8X+1Smb+r+o3KRaLYp0OtulWzvMpH05bX2l0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KFCn1DP55YV+jbmci/kO+Oghj2gI0FuYTLu9Zj3HmLqYP9crFgyF/tX+e0Fh7j7px
	 aijoyJuVhGcV8tdp/YpRpEEWiyGbXBLBUQCMmiRewVV0bcHA4DJdViFCrAzwoN7U+4
	 crZAwRc9cs+kTOcuFeqiHAqVcB3hf/OQiKeWkyxi+5lj9zI7ISXGN1NJBd8TNEChdv
	 aFQlm+8MxWCHf59Zew98PMRwnRzMhUC+X3H55cPROjeNoteSuHyCjvZgQkdbAgKd3M
	 IZDnxPOi4Ba0lxZaHor7DY0GxGsxYB/etItzs1Y8vau7KPw+pbSKYnOMoMjRtyxTTk
	 Wgq573gKMqEJg==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: cpufeature: Mark DCZID_EL0.BS as FTR_EXACT
Date: Sun, 13 Dec 2026 20:15:45 +0000
Message-ID: <179717856608.1320331.2367587194022829280.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208-dczid-bs-exact-v1-1-3bca846f12e2@google.com>
References: <20261208-dczid-bs-exact-v1-1-3bca846f12e2@google.com>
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

On Tue, 08 Dec 2026 16:00:50 +0100, Pierre-Clément Tosi wrote:
> As DC ZVA/G(Z)VA and STZGM write to naturally aligned (4 << BS)-byte
> blocks, if software running on heterogeneous systems were to use the
> sanitized value of this field on the CPUs with larger BS, it would
> inadvertently write outside of its intended region, potentially causing
> corruption or unexpected faults.
> 
> Similarly, FTR_HIGHER_SAFE would cause software to skip over blocks on
> cores with smaller BS, an equally incorrect behavior.
> 
> [...]

Applied to arm64 (for-next/cpufeature), thanks!

[1/1] arm64: cpufeature: Mark DCZID_EL0.BS as FTR_EXACT
      https://git.kernel.org/arm64/c/b4c0cbdcc6b2

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

