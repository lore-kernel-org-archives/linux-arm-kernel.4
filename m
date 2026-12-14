Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8983606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I6NWT5Mb;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xvOCYbJt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f3QrUcxS4EyjtlHUzLUQ4vdo/nzW18mXEV3CibnlcLs=; b=I6NWT5MbROHsjozWHmRXreC97A
	cnvHh5B3zNMASvCxO4zFPb14IODr5plA15OeqHi5cKAh7S6EjDVEzJkfmtoRH9mHHwKSu5x6F746X
	9NkFIsGu4CfX60IoRKaHKaUCZmYT4f8dDpxBWmZXP8Cc5hXAcBR3rroTO7s1nec0VDAc/nZ6CzEj6
	cl4y7DTXS+6FSRVfMXKmwC4FrSnDwAUgTRLRzt8t2DRO1Qp9uQBRdGg8cY+yy1iUfRK1uxSVtbFDt
	WvY/rtFYQK3k0lsxs5gV3bsFfpD5z6yqS9BPc7MQ1j6x1NdzTRJthU7cBFh4+dzC077cOK8/uevdl
	jRH3GEDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0tm-00000006aPu-20Zg;
	Mon, 14 Dec 2026 07:55:06 +0000
Received: from out-148.mta0.migadu.com ([2001:41d0:1004:224b::94] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0tf-00000006aMS-0NYk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:55:05 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=f3QrUcxS4EyjtlHUzLUQ4vdo/nzW18mXEV3CibnlcLs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797234894; v=1; x=1797839694;
 b=xvOCYbJtb4bXViVaP7W/O9Xoo8clDqQ3A73VwTR1hv2teAS/xxtTbnXgcuIWfdCu8AlsbxyE
 EREFU+RgOChhyRARPOxKgDkzIJYhVFUJ+zow9/oYm86I0/cr9hziYmH7bKOxBssP/8/6KOSQXtw
 wpfkSv7y1YLRveeqbySeADR0=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 659b85479ee53401;
	Mon, 14 Dec 2026 07:54:54 +0000
X-Mizu-Trace-ID: 659b85479ee53401
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso8565e87.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:54:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEh+Hf9Smadzlp+G+3jReKFKJ6GBNhKSwPupOQOH3IiJl25K9q0h4kv7KZfXnUU+K3MUy6IJy3FAafWwbFzBk2L@lists.infradead.org
X-Gm-Message-State: AB4q+uGr2AXYgXNgK3E+lJ8pNLj0tCJ919J0B3HOKgvTGhfUcMLgE4Z1
	8ZvrqD5TdVV3tf2a+W/jXQx6R7V8kinR5494OiAQ/tnQQU/QDac7C7xezCU1Yz9fgYarrPTVcBF
	mf1kIuftyW4/Y9PdLfGRzpvgkMv+TbLtXtHURbJa4
X-Received: by 2002:a05:6512:308e:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c5133957famr107511e87.29.1797234889685; Sun, 13 Dec 2026
 23:54:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209082612.248647-1-fuad.tabba@linux.dev> <axpsPsUK67f2h7HA@google.com>
 <axx4FRMNEwMseO3Q@willie-the-truck>
In-Reply-To: <axx4FRMNEwMseO3Q@willie-the-truck>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 07:54:13 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
X-Gm-Features: Aa3M54oUIVADluQFfmgMRS2hFpRfn9U01DwuMEqxlr7y6K_JxC8MaRTw75_SOeU
Message-ID: <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
To: Will Deacon <will@kernel.org>
Cc: Vincent Donnefort <vdonnefort@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Quentin Perret <qperret@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_235459_361270_CC48AF1F 
X-CRM114-Status: GOOD (  23.97  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 at 22:24, Will Deacon <will@kernel.org> wrote:
>
> On Thu, Dec 10, 2026 at 09:09:18AM +0000, Vincent Donnefort wrote:
> > On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> > > KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> > > on the page and donating it to the guest. For a page in CMA or
> > > ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> > > drops the pin to do so. However, if another vCPU's pin_user_pages()
> > > holds its pin on the same folio, the migration fails and
> > > pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> > > That vCPU's KVM_RUN then fails.
> > >
> > > Rather than return to the guest to take the fault again, which would
> > > repeat for as long as something else holds a reference to the page,
> > > retry the call once under the mmap write lock. Other vCPUs make the call
> > > under the mmap read lock, so they are kept out of pin_user_pages()
> > > during the retry. A second -ENOMEM fails KVM_RUN as before.
> >
> > It feels like we might as well take the write lock directly? The hypervisor
> > abort path is serialized anyway.
>
> Is it? It really shouldn't be, so I'd rather fix that than make it worse.
> Which serialisation are you referring to?
>
> > Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> > solution either?
>
> Yes, I think that's a better fix. If the VMM tries to map pinned memory
> into a protected guest (e.g. Fuad's pipe example), then the vCPU is going
> to stop making progress when it tries to fault it in, but that's on the
> VMM and the system itself is fine.

Ack.
/fuad

