Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D434606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UVHwijVX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc5X5HGM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8/uFexDqFyy6jZmFtl+iLLFgVaXQmfgpVj0Zml6b7OI=; b=UVHwijVXT0L0ld
	xsiRBwa/F6ScUZfFZaA2IA08endU1cffVONRrT9Bmo2EDTQnIydNcBfROiigoq+S93AWSaZmWCtHl
	zTtxZa3ZOzY8fnLW4VMUe2tWs1uSRX7wh4sMSqY1mSyVFMp3LYTIYjgj9rBcZa47kxlNf11sabhG7
	gc4j/LB8rYb7RsCDLgUx6u3DXdk7kfzg7UYebn7dSAiFJhvxQSeUngeamRrkscmpX18E0eJjMINnu
	In/4MK4zWtlXNskv39tpu5CZpF3Z4LeMDyuYHGNqKs0hJpz9d3zA4ecFXmiAM5ImkJ5bfy77x8XDx
	e2n2DpyRkpWL9VXRhCJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYguP-0000000Au04-06wM;
	Wed, 02 Dec 2026 09:45:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYguN-0000000Atzv-3tzz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:45:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 62CE145635
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 09:45:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3111F00897
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 09:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204751;
	bh=8/uFexDqFyy6jZmFtl+iLLFgVaXQmfgpVj0Zml6b7OI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gc5X5HGMTooOjVfPDkLN8TrsY4i/nhdhit2fsNJr+lEx3nomNSjkON75KtO1lECkQ
	 Vxdrurhw+13t/uR7BuSnaiuQ3o6z1w4EWTB0/55Tht+BchPkrRtYAvVU/zW5rDrV22
	 jI3WHd5yrpXm93vfKnF6ZsElE84CqYt3SEo4K/DEJmhMw3XIfTwPfOduJf/WLCy/k7
	 QtNRXGfB95cat4p/2igRKtbVxB9Yt+gCR2k8DoJ6nggUsZ6bQHR5fc30544dAudsPW
	 VBzxHXGZ+SMUlY7ifKQWOmHQ+caEFu1JJ6rsYnlpsUxAbTaC9fOWg+Fz6GKCQooCTN
	 u4Pf56+eoJB/Q==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94965745d92so1256073085a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:45:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGrW/qZ5J4oQ8l7MDzCT74j0R+eeqc6DapXqOJTy05NDBxKxa3bBZ2P62zIvL4EEtH98OrL6JMdrjVdLku+FyHr@lists.infradead.org
X-Gm-Message-State: APuU4Z/UVuqrzNqIwF7SlnsrlJLX7QPyQydpx12Ir6oRUGgvdLjn17OT
	mS8UHI7gah2G/2z6aM99FxnkfxW9/m4XVol0tSsDIMWFxR9wy1xpqoy0vSiX1pT0+yIFNL3fEn6
	DIP9YNCuY/89G4Z8/hvuf5+RIBhVcUHI=
X-Received: by 2002:a05:620a:46a8:b0:949:6476:91da with SMTP id
 af79cd13be357-949ba99481amr7406336185a.31.1796204750388; Wed, 02 Dec 2026
 01:45:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
 <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com> <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
In-Reply-To: <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 17:45:38 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
X-Gm-Features: Aa3M54pMkx5kpWHVjteZdGggumNKDeNAA3gOZAGZD89G_XaFvvxx6Gab1aSkpvE
Message-ID: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Wen Jiang <jiangwenxiaomi@gmail.com>, akpm@linux-foundation.org, 
	catalin.marinas@arm.com, will@kernel.org, urezki@gmail.com, 
	linux-mm@kvack.org, dev.jain@arm.com, ryan.roberts@arm.com, 
	anshuman.khandual@arm.com, rppt@kernel.org, leo.yan@arm.com, 
	xueyuan.chen21@gmail.com, chleroy@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:36=E2=80=AFPM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
[...]

> >
> > Hi David,
> >
> > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
> > area until the mapping is complete, so show_busy_info() skips it the
> > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > the stores to area->pages and area->nr_pages before the flag is
> > cleared. So this race is covered as well.
>
> Is this patch already upstream or could we still add Fixes and decide on =
stable?

It's still in mm-new/mm-unstable, so I think it's perfectly fine to
add a Fixes tag?

