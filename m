Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F8FA606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GrBQB6Ym;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KgazlE9L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Mime-Version:References:In-Reply-To:Message-Id:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dc7j5hvR/J/lYyh0+k/jPQI/TWXVDXN9cLuCDYv6G2I=; b=GrBQB6YmZbnYPC
	GkITMl2239LF6obgz9OQAZAx5SOjZUubtPv26LXtzd4A8fQcDm5DtqAnp2Ow7nvdwb+fsdcOdIyjN
	GXspC7Idm2w7Fiwrz1Egw+8iPIuAbm1PWYKn30UzBzhAbHKC0y4rMXssSX9egO02llsG3BuhIStDs
	CVhwyMOAbqaSF04AoBBwyzPRc3dGPoC2TF4y/kYwNSgG1DlOj4XHplbL76mBYGeTF8ISTIlqamfOx
	OjnJel7B0o4wh8fNc/Vwwu5v8ODB+QnAQjh4yPkb/oz7LPWmMRbA7dfVVKWHAO2Rp2AbZs8zafFTz
	ojt6lawLEfPe1NWrM0yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs1p-0000000CqeP-33P5;
	Wed, 02 Dec 2026 21:38:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs1p-0000000CqeG-0eOi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:38:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8FD3541461;
	Wed,  2 Dec 2026 21:38:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4121F000C1;
	Wed,  2 Dec 2026 21:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796247496;
	bh=Dc7j5hvR/J/lYyh0+k/jPQI/TWXVDXN9cLuCDYv6G2I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KgazlE9LhSQc9usiy7fVa2wtOUvyAm8LDQEBG5oHivAXOtpimGLkB4reWC/Hv93+r
	 vga+gCk2+ysR1CAU4WtKtpI0fb0xRfpIc0iVXQ81hybIz/260csyUHImaImLjoEZ1+
	 fULA/a5PaOvn6Bt5ICzeWjx414wWbTHQmIRAreJw=
Date: Wed, 2 Dec 2026 13:38:15 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Wen Jiang <jiangwenxiaomi@gmail.com>
Cc: Barry Song <baohua@kernel.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, catalin.marinas@arm.com, will@kernel.org,
 urezki@gmail.com, linux-mm@kvack.org, dev.jain@arm.com,
 ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org,
 leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org,
 maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
 ajd@linux.ibm.com, jiangwen6@xiaomi.com,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches
 for vmap() if possible
Message-Id: <20261202133815.8e89255e321f272c2b2c4146@linux-foundation.org>
In-Reply-To: <CAHKocdEXb+UfSi7r+HAy+PJa+8ApmFjkK4f8f9Dh9fhYssiE4Q@mail.gmail.com>
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
	<20261107134953.748622-10-jiangwenxiaomi@gmail.com>
	<949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
	<CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
	<cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
	<CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
	<CAHKocdEXb+UfSi7r+HAy+PJa+8ApmFjkK4f8f9Dh9fhYssiE4Q@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 18:23:00 +0800 Wen Jiang <jiangwenxiaomi@gmail.com> wrote:

> On Wed, 2 Dec 2026 at 17:45, Barry Song <baohua@kernel.org> wrote:
> >
> > On Wed, Dec 2, 2026 at 5:36 PM David Hildenbrand (Arm) <david@kernel.org> wrote:
> > [...]
> >
> > > >
> > > > Hi David,
> > > >
> > > > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
> > > > area until the mapping is complete, so show_busy_info() skips it the
> > > > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > > > the stores to area->pages and area->nr_pages before the flag is
> > > > cleared. So this race is covered as well.
> > >
> > > Is this patch already upstream or could we still add Fixes and decide on stable?
> >
> > It's still in mm-new/mm-unstable, so I think it's perfectly fine to
> > add a Fixes tag?

On Wed, 2 Dec 2026 10:13:34 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> Apparently this thing here fixes an issue:
> 
> When CONFIG_PROC_FS and CONFIG_NUMA are enabled, a race between vmap()
> called with VM_MAP_PUT_PAGES and a concurrent /proc/vmallocinfo read can
> cause a NULL pointer dereference in show_numa_info():

/proc/vmallocinfo is mode 0400.

And I am told that the vmap(VM_MAP_PUT_PAGES) callsites are also
privileged:

- i915 GVT setup: Host administrator creates a virtual GPU; this
  calls shmem_pin_map().

- i915 selftests: Must be built and enabled through driver/module
  setup; normally administrator controlled.  These also call
  shmem_pin_map().

- I/O-iterator KUnit test: Runs at boot or module load when
  configured; administrator controlled.

> Yes, the tag would be
> 
> Fixes: b944afc9d64d ("mm: add a VM_MAP_PUT_PAGES flag for vmap")
> 
> David, do you think it should also have Cc: stable?

The patch needs some dental work to make it apply to mainline and given
the above I'd say we skip cc:stable?

