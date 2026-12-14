Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71D9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZTBBRJv5;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ERmDGWBo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=; b=ZTBBRJv5m6IJ1g1XZ7N7BW4+xZ
	68sgyQNJmsrASDU2Z/PWYmBRZL+1o4aWi4hQgkJalPmV5KPex9cmTibJVKjreP/ios25npTJk39IZ
	Jz2pDxzT3VL368Lv+mhR4JoUjV9nUALKmlSuUdXAOrkelHInLats0tf23pliYLmTMgQyxxyCZ4zyX
	PwkYQ3Rb8jxeWG/ff8V/GsWDtYMbiKyXVnSLTasA8rtC0LTxeTmgJaNbca/HbACqnSTRAjtMIOIHE
	xnt7uW3J+escmrZc4zcQufVAB9CaICFOhNe20iSuHYHmYKXQdcNTx3qY3gRxNubITBESeyBLm1lsR
	vkVfmrfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFai-00000009A4J-1OiC;
	Mon, 14 Dec 2026 23:36:24 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFae-00000009A3W-0Z8x
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:36:22 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c55b2b09e44so28357766b.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797291377; x=1797896177; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=ERmDGWBow7YwESgCUz39cIMuJPh/TgIIvmLg4XP68oZUycPPCHu1HhRonY16FNos2q
         SVO3gcZtKUmjv7t9RuNJji18T2IZx7kjZ7FdXBCiIEdEbammz/bRhK/I8SyHOY1LN111
         LrcykHlvLBaTN8Hhptocwhn8rE/YrDp0Yercc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291377; x=1797896177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=QRC+pM/t2nnpUfT59qOrRpm7mnjR6e/rt0kBJnBKZDr4iCasuuG8STCl1StXL6zkdC
         TVJh5sKIx+1hVhkufDmcjjUoD+f+FLRvab3JRYkzMn3tfiiOH4/82NLB3tBJFPmpzupJ
         dMtlZsP5CwSBqAz+p1DqVdSsrdooP8Km+TCV6PTdo4bYErSAMGmaly+OnSpgEgJIBeb6
         wSglnS/vWK3Nte8nMqz6SMewr9HdIk/KQzwMUGwF68JfAvD+P91IcPPrzSiu7hlRrTfG
         MJbploN++Y8iqA0fmLYmukVv7HEGn6vbtaOiNoPKKNGcY9pLTfMgNSvMoPiOYIR1TMIl
         MtnQ==
X-Forwarded-Encrypted: i=1; AL+hErEyLSvqj2BUFpresnpcU9+YpAZ4nydvWfBcwtayZhU85T2w5bsEgI4CkuU7e+7oh3jyDuf6P4wKYotgbK6sbBGK@lists.infradead.org
X-Gm-Message-State: AB4q+uGiTsNQddkRQnOh1LiSEzynoZ8+THsiWqEKJEDDImjPcCo6s70t
	4uM89oxrIraVfo4iiiuP6dXuEsx/lPClooxUqINXhSORUHNo7mjxIew49BipS8jTLQF4xd7v5SP
	UDxlbdPg=
X-Gm-Gg: AZFdTZe7csqRKEbZlOYpBfAyXSqih3I4oLmwsQ5mv0zt14yolmldvNDeyjppAwkhDYY
	XJ6q+7TN3lx8l7T8+t1qShyCayNqf2c51+/ysN7YDO2aUq05bI59fwqXEl8cRqeTsW4y/O3hT8T
	hTeZSbBicSqz+6signWtTG8rC0V0gGgTj2D/NHlpTF9ABLUs6f1cap+5BBguG1XqJ2qVxSyvmLt
	HA4ZUjhMQF5xx5BpK2/Z1K2ZHTuZTrjcj8EPqYQcs66voLmBVZ0g9cEPNkJ5RUulGqOpXMkpZaU
	O2CN99Md8Lkh2ySOHvMVj8GvuiGM2W7P6QYvqeMEcz407DJU7V9CGnQQdXGpeHLc2KhF0JdmU+R
	xn4PDoCMiDDDEsmH67hy1rZ7Y71AIqLt62tgj9G9zwffWi7X3Jt+0vbYjS8GVAOramt1zFjcqqt
	I9tRT2YA7i6CVbWVmS29pmUhQUxje6DF9qK3IKLmyYz8Olnz6rCbOVmnlaE1+8BglotKjOUQ6XJ
	9Ik0/lz8OPsDNXLXEcaRYkON/xvfnNdAHrKyLznwLkW1sBkdmqweSkXzZUolEcdr1CIeoelXuP1
	O0mFd3Vi1xCKTkYF9ALRWDYimPa5xaosXvOsKZaZqOT3ttxwxiREKgGF29DFvCTb1BeezUgI6hb
	c8oc=
X-Received: by 2002:a17:907:86a0:b0:c55:9ab9:970a with SMTP id a640c23a62f3a-c55f3a7bde1mr536546666b.16.1797291377341;
        Mon, 14 Dec 2026 15:36:17 -0800 (PST)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com. [209.85.218.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510f03cfsm6898566b.70.2026.12.14.15.36.16
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:36:16 -0800 (PST)
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55ceef2408so25882666b.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:36:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEX/VtUby6nMWfJ0rol7Ejq8Fu1OddOKyDv2SUYrfu84HOPzhJ7Xc0lMn/gS+3x+FRN4FPmZdBjxzNHcTI00zjI@lists.infradead.org
X-Received: by 2002:a17:907:c392:b0:c52:4d8d:cdd1 with SMTP id
 a640c23a62f3a-c55f3bf0a9fmr496807466b.41.1797291376379; Mon, 14 Dec 2026
 15:36:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
In-Reply-To: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:36:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
X-Gm-Features: Aa3M54qpbs1webEZzH5IISlVBtbSDN59LiXXrckdiqlWO_BGwyIhZG14B2qVPrk
Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_153620_509351_26E7CCE9 
X-CRM114-Status: GOOD (  13.18  )
X-Spam-Score: -2.0 (--)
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

On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > Look what it also points out based on reading your notes:
> >
> >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > readlink_copy() while holding the target's exec_update_lock. name[] is
> > already a stack buffer, so the fix is to move one line after
> > up_read(). Christian's planned lockdep marking of this lock would
>
> I already fixed that.

Yeah, the point was not that it was a bug - the point was that the
tool ended up able to flag it.

All without running any kernel, and without any lockdep hackery.

              Linus

