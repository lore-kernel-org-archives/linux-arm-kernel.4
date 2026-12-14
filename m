Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C0D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gCrdk4/R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NB2Z3nE7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=07lCM7dobyS1zehz2LNzOmRVPiYHDEEwDNDLUlmZxTM=; b=gCrdk4/RcAFmtB
	1bTY04L32KjKaNrWoRgwcJXXlZ8xi2wz8Rh8fTSoBAzuAiFiIq9cgvM8nwMj/g9qPI3I38Q2Rb2Pp
	3DE1PvvTgTTkeViG6KbtZbG322QGD1oRikICPXkNgnqbUVflwiwWUkuI8YfHIMBcn1+VSjVF6GiRE
	SPoMUAbwrgwExK7VhKcvF4/BDuC+QKtCIyaYlWmjDSc+Y8hQkZbpQUoqRM9O+lxryzjCyITPZfTvF
	8sCQH3iWO2n4YmBLY3ap4H5ovf6yKRhIEu/IFsvYgWwJj9Gc6MSWJYX7Vc9n6LD1XLOyziWDMcwq3
	klFIJtVY+4/NGnlELRIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCo2-00000008rlM-0nCm;
	Mon, 14 Dec 2026 20:37:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCnx-00000008rhM-3YeW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:37:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E96AF61920;
	Mon, 14 Dec 2026 20:37:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051411F01565;
	Mon, 14 Dec 2026 20:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280672;
	bh=07lCM7dobyS1zehz2LNzOmRVPiYHDEEwDNDLUlmZxTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NB2Z3nE7L9OUECzmW1Ow1afeVH1G2hK2jr/KcOjVT5cFkXlmEvm5w2BSwKJS3JoYr
	 P+TShxGeLNd8uFwW4Ra46lZZYCS+NqBHd3FAm9939ie5Rn5Xx5XELchELGxXGI4Wif
	 vZLk1ne4sVLGEVs1xmZrEnDx9OP0oZY1yLDNCayrsqejMhk88/iCrvJKL9oCi02JZt
	 cJxefmA6Sj+3f4LnnmBLI0z0oXVb0sZxfruew4DPDgtfjnx5TXXAoRRV+L6fQ5vWHI
	 F9Gs1Cl4Kf49Eei8bciSTLZBLim0p9KtecIXkUXV7E+VDJN6AzW4vM7M8/m95d3Jq0
	 Gw81Dc/mFiBdg==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Mark Brown <broonie@kernel.org>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] arm64/gcs: Store the GCSCRE0_EL1 register value not userspace mode
Date: Mon, 14 Dec 2026 20:37:26 +0000
Message-ID: <179727176225.4176538.12265159057554023624.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105-arm64-gcs-store-gcscre0-v2-0-954d5bffd69f@kernel.org>
References: <20261105-arm64-gcs-store-gcscre0-v2-0-954d5bffd69f@kernel.org>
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

On Thu, 05 Nov 2026 13:00:11 +0000, Mark Brown wrote:
> At present we store the userspace GCS mode for a task using the prctl()
> value set by userspace rather than the mode configuration written to
> GCSCRE0_EL1 which means the register value needs to be generated on each
> task switch when the new task uses GCS.  Since the mapping between the
> two is easily reversable switch things around and store the value that
> we need in the context switch path.
> 
> [...]

Applied to arm64 (for-next/stragglers), thanks!

[1/3] arm64/gcs: Ignore attempts to change GCS mode during signal return
      (no commit info)
[2/3] arm64/gcs: Move gcs_check_locked() out of the header
      https://git.kernel.org/arm64/c/825bbdbefadd
[3/3] arm64/gcs: Store GCSCRE0_EL1 values instead of userspace mode
      https://git.kernel.org/arm64/c/de5bc22b6bb5

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

