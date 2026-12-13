Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D056606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kvq3tfrX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmQa3mOc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FW4Y7N77+kYd7Vdm/bwVaM5OI0QyleZO4aneNACjaXk=; b=Kvq3tfrXRlDhs8
	50c/JE/TQLgll/PHiIeF6DarN4QlspfhwwinsUgiPnHLYGtxeWTH/hnF08Fk6A59Ncq0qkrS4tSOU
	Y7DoVIbjQcuu/5gJN/v6LZDrrhFvIUZMmK4GKDDGG7EOgEVPVRw0ymG7eRMaLH4Hbqk5DUCBw96Vx
	sKd6JyKCm/NvwE6GEHE26be6nqcZ/AZ5rBrFe2aqfTYI17hsK27KYd7NKgR97OHAUZBp/rJkDiyAb
	fQYjA8neHxZXl+NO7PREmiROwvHcxABqL79O14LnKluqaGYRhaZfTf8CvAs7OHyrxq84AQNAUO5a6
	QosIP+uWEoT4G1BVQeoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0O-00000005eQg-05zW;
	Sun, 13 Dec 2026 20:17:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq00-00000005eDS-2zPd
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2A71A60D8E;
	Sun, 13 Dec 2026 20:16:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3381F01565;
	Sun, 13 Dec 2026 20:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193007;
	bh=FW4Y7N77+kYd7Vdm/bwVaM5OI0QyleZO4aneNACjaXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jmQa3mOcD4G0kHfJ2Wr3AsIhQSZGC8+wL6cOQ9KZpF+zru9b1eCvN1V2mUxPF9d//
	 HlduXg7LSMjKB3hGPpK7Ii+uSylcxHstyWtJ2ToeCYpV/eTXgBswYN6b0EX9rinitv
	 egOM3/zpAVtaroTqbhA4/ywQNIN4tFF3D3VX/iGuZvW7PqU3GzqQc4tWVdY5Cyrqvt
	 gq1f+82fJh3PuLahlW2oVYExQ9A0BoohH1qZ9QxbV+oDHadzX5jnA7x0XNYhwRfsuZ
	 QFxZ61Fp5iQdTHd/n4fM8Swf9KE79p6+C6D4CKdGgKZznhsuZXCBSNUBCGJJ7Yx6sT
	 xCRyqe8bcPSXw==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	shuah@kernel.org,
	Long Wei <longwei27@huawei.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	broonie@kernel.org,
	kevin.brodsky@arm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	hewenliang4@huawei.com
Subject: Re: [PATCH] selftests/arm64: signal: fix inverted feature mask in diagnostics
Date: Sun, 13 Dec 2026 20:15:42 +0000
Message-ID: <179717327784.1220835.15506589780180184584.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261114081013.964933-1-longwei27@huawei.com>
References: <20261114081013.964933-1-longwei27@huawei.com>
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

On Sat, 14 Nov 2026 16:10:13 +0800, Long Wei wrote:
> When a testcase is skipped because an incompatible CPU feature is
> present, test_init() reports the feature set with:
> 
>         feats_incompatible & ~feats_supported
> 
> That is the set of incompatible features which are *not* supported,
> i.e. always empty, instead of the incompatible features which actually
> triggered the skip.  As a result the diagnostic prints an empty list and
> gives no hint about why the test was skipped.
> 
> [...]

Applied to arm64 (for-next/selftests), thanks!

[1/1] selftests/arm64: signal: fix inverted feature mask in diagnostics
      https://git.kernel.org/arm64/c/a324c2911f8b

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

