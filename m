Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3DA606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lk+GRK5l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/Scf9uw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fji+/RnEAfrSx5HTX6uAgGS2GgRJkcaErAYJebjx4aA=; b=lk+GRK5lWfIozh
	QsHlCi3bFTDtpA1r6VvAETTvuEJRjeTtAFMX+AJfryjIZTIQ6KC2m5OZlnoJXHSAAdLtPT4VI1IQw
	0rT5qh0GUT32yoOI/3eVezzTq7pO2L/T8SCJdu1uoFoE0FRArcOmBFQtTw/jBlJYmkm99Axao+wsl
	LcnkP1Lxg1ZVih/tUY5muKQ7f1enh6Gcfwvpey8xT+Uxo0bVo8gAK+XMu0fGUjseNdEERaYO1UlhP
	t6oy6HVwAm/2iPXCVoPPv3vSsVFqG1Y453MIFK60/ZHf32M2K7OEdYkLlC2iMzj6CdD4ROpPKjXe3
	gB2LNqcYG2V3UME3jLDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw7r-00000003eMu-30jF;
	Mon, 30 Nov 2026 07:48:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw7o-00000003eMZ-43OX;
	Mon, 30 Nov 2026 07:48:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A58E40AFE;
	Mon, 30 Nov 2026 07:48:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572DE1F00899;
	Mon, 30 Nov 2026 07:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796024916;
	bh=Fji+/RnEAfrSx5HTX6uAgGS2GgRJkcaErAYJebjx4aA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c/Scf9uwh/cZKhzruaI7s/ZMa735zPr4gkm1mwkMwjMmhCHEzycqmGi3x0jJaQE3e
	 RWBXjwdz/MvFnoo5mlcMkogQxSww0DwuNG562O6EG1wf0IOVrDYZw1aSfoK+0HEKJu
	 sPpDvjn4SehDDk9sRkZnAT2dYEieKLGMIF4ImLb1ILjyYxm3Qi2yiXpsxRdnBYRP1e
	 gVSwDk87eJQjlYEEQylAzWEBW9lEhGPxR2/wGdtb+YK0bGfdYXWs+TmSpoUFUp7UfI
	 p25SGRD0dFAVLhC83w4aAyJBaLcri1YX21JGAZZB/9SZuToKD4+I2Y/3Vm3da3fJQ7
	 K7z27ydKUdGsA==
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Jingyi Sun <1045704958@qq.com>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Shradha Gupta <shradhagupta@linux.microsoft.com>,
	Thomas Huth <thuth@redhat.com>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Pingfan Liu <piliu@redhat.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Anton Blanchard <anton@samba.org>,
	Russell King <linux@armlinux.org.uk>,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] kexec: use phys_addr_t in generic crash_free_reserved_phys_range()
Date: Mon, 30 Nov 2026 09:48:28 +0200
Message-ID: <179602490001.245713.1051702050206827153.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_6C2575CF2AB88444E0E9D05E5A2C4FD9DC09@qq.com>
References: <tencent_6C2575CF2AB88444E0E9D05E5A2C4FD9DC09@qq.com>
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Sun, 29 Nov 2026 18:28:09 +0800, Jingyi Sun wrote:
> The generic crash_free_reserved_phys_range() in <linux/kexec.h> takes
> the range as unsigned long, but its only caller, __crash_shrink_memory(),
> passes resource_size_t values from crashk_res / crashk_low_res.
> 
> arm64, powerpc and s390 provide their own crash_free_reserved_phys_range();
> all other architectures use the generic one. On 32-bit architectures
> with a 64-bit phys_addr_t among them (e.g. ARM with LPAE), a crash kernel
> region above 4GiB is then truncated to its low 32 bits when
> /sys/kernel/kexec_crash_size is shrunk: free_reserved_page() is called
> on unrelated low-memory pages, while the pages that were actually
> released from the reservation stay reserved forever.
> 
> [...]

Applied to kexec-7.5 branch of liveupdate/linux.git tree, thanks!

[1/1] kexec: use phys_addr_t in generic crash_free_reserved_phys_range()
      commit: 1d33d7e3c7866646436cb493311b5ddfd6477121

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: kexec-7.5

--
Sincerely yours,
Mike.


