Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A28606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QrsMc3h2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQUWMKIl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A157f+DZlVa1g2LycB4dp+rXutg8iXV0dt2MVKoXQDY=; b=QrsMc3h29Ah1Yz
	v44DXV4r2MoeCdz3Oal5t1KKhZoFqoUjEJ8J7T33oHjXI3fo4kWKtzVXDtbxpqTcJybT3tbfK+46D
	3lUUzuhPPNAaj9cgFm5vgFjx777D0VmzUWJR+kqaq/fDn5V6A7hZK7XWsahAWhruXJYv/V9vQXp4+
	NV3jRgCffRo6tf/c5jdw5sQV3SZOq0OStrmgvhkb4W+1N9C8Q6Qn80R1ZZRlBttMvoUHIfPM6YOY/
	co+vc7irw3YGyaoPhmTF4sTUSf1bxaY++ke3L7Yu6ymI5AylqjSAV27AW9TK0MQUZZZNjbZMEw8Z/
	JdRACuDG8TCy7uMI5Alg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCnv-00000008rgB-3nKq;
	Mon, 14 Dec 2026 20:37:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCnq-00000008re7-3Os0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:37:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 82328408E7;
	Mon, 14 Dec 2026 20:37:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CBE41F01566;
	Mon, 14 Dec 2026 20:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280666;
	bh=A157f+DZlVa1g2LycB4dp+rXutg8iXV0dt2MVKoXQDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TQUWMKIl/TYNBqgEUSAIb8vYIJGDZ8L94fPMOp7qZkhoitnVGEi95MYQJ0vyqcq1Z
	 Yg07DhGDHSxXgwbNj5iNIPS6D7UXABg/wDj6Voo0yN8uI3CLICogUXMsYMllTRSUFc
	 az0PnZQP/d7kxi/D9/9JeZxaXpnVXikoX9JQjSMOyH1+CrN3jyJhwGD7xPmsEGVcml
	 FMOqh9jAsTDyRC5UDoYh/q8YcqkLCSfsCVazjLoKvI5E3d0R9x7azCZicg/o43a3gN
	 0O6Xtx0jfFYR8AI+VvGzHISu3ZPuG9o+zQn05Rtx5OdK/ZEq4LmtOTxL/7o1lft1a5
	 hyCpgvfwVHhRQ==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Beata Michalska <beata.michalska@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Vladimir.Murzin@arm.com,
	christian.loehle@arm.com,
	suzuki.poulose@arm.com,
	xuewen.yan94@gmail.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] arm64: errata: Update AMU workarounds
Date: Mon, 14 Dec 2026 20:37:24 +0000
Message-ID: <179727119956.4171064.2289305485240615024.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261112191211.3336725-1-beata.michalska@arm.com>
References: <20261112191211.3336725-1-beata.michalska@arm.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 12 Nov 2026 20:12:06 +0100, Beata Michalska wrote:
> This short series updates errata for AMU core & const counters.
> The last patch in the series tries to optimize a bit the paired
> readings of both counters, so that the workaround checks do not
> skew the results. It is also intentionally the last one, as it
> will not apply on older stable kernels.
> 

Applied last patch to arm64 (for-next/stragglers), thanks!

[3/3] arm64: topology: Reduce the skew for AMU feedback counter sampling
      https://git.kernel.org/arm64/c/8fc24d32a371

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

