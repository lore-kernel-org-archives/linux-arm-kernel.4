Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD48E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fjKnaPEc;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Lna7Zoh2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=; b=fjKnaPEctBnviv
	FXtA2kNiUT2OF1pNRK0yBCbq4jwS/IRqUuSJUFe5Au/IteijFR6MQ597V18T+PVPk30o4L4ZXzRKJ
	NOTFA6HxRm//LVkBmKnLFrKOitephiKjovE3caDU8jMJe2p51r5Z7yvkADH6NXhEceQ0uENfZZ/sb
	vFzXdGy73X6Hx3hSkpBGUHj1QyA0+7ZHPeBb5dz7sCqvzFcJfD82B0XGF+NfNc23V7PTYiwQqAglF
	wxlE33CiV9hHqkFn/HiZsYB0nkloyJhdhI/1WMEBHs5gXTFcgSnGxiAajLxhClrIGONlZnS0NvKwR
	ErOiIzw/sM8beKsmUpLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFAV-000000097Z5-1iig;
	Mon, 14 Dec 2026 23:09:19 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFAS-000000097YM-25gX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:09:18 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso79251a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797289754; x=1797894554; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=Lna7Zoh23nmgdD0PhljSQjs2mhL3qWLx47QfjMYn90lzFVzoDkUtNBust+VMcIVSUn
         jfKaNw1wXcrecY/EdhV0kpLoCFcybqNThzkmtRbQJL4Am6OgLFRZK+3UOLtnzKOrqlCl
         5KWIu3cOG5ucKKtVu1YPKT4sGISpn2CBY+jEI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289754; x=1797894554;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=EUAFmnAfsk3Pa1T6pDZyYaaE0z9M691fna1MulKzfxNdh+NPJN8Kjj8yFRTr9GHFDZ
         85IJBGof1gjPax9kRgWK/0jk9vUMnYN4Qy3AatCnRueGJYxkt9gPph6fI+DnuWBPiUSv
         aWGOcIyVgXu8Ex7WRR4qfHS8ahjH0D+7/AhJKC5jGSSiJeKR3qRujiQ7Mk0jvKCXPAiF
         1euNRotA/8bIlHlmxZMa57Bl66CJoSB2TYRqhmKNLxHQki7RFX9MTL+a8Lzi6VIkhG5t
         1Ic4k1cQPh8xOluq+iOOxSpEqBurdSkAAVff7ORxWdq3HOYpwzGu2AK+L0FRCwBMR+mG
         8R/g==
X-Forwarded-Encrypted: i=1; AL+hErHXnqhj/gmPyYf5IKaPpYsaFC8V2bKVSnmgrDX955ocmtYNAQe8qyrEsRdCByG2DCbJ6vI7+iHPvnjvCvmt5nbn@lists.infradead.org
X-Gm-Message-State: AB4q+uEr76ou+zpb9IY/hj4dsiZPH8FbTv9htsC9P6E87+wwiTxP/kYO
	RfBfAR2yDwjgFgQvLneumIQ8ZvOiM//qQznq0qdEqBX+9N3jTlqxmLA/q56Eq9O+f/ZhZmPPnNo
	9utpzVDs=
X-Gm-Gg: AZFdTZfgwTHJEYCFoFilz4Gnd5l+LHNfS7KdaxB6rR1hoOKeZmBj4D5EEHDf/eZ15dz
	n+OEkLeaQaq/fDEWtoUluRQ1JG4BwcFO44ioR1HQSNwJ+URE8rYMbe7UpNJSl731tKZiG79LLVe
	CLEx/hktUQtDCH2BJFRl1SpX6nVDfe3Vo2SalkrpPpIKe6jK9nyacsi4Kvj/z9q8jX4MclqD7x1
	UDmLhLzJO5FKHBT6EECTZrDR7m6jwUmGC5Hxk1ory2gkZFtVT1HUC/LNthpYxKQfRdGHIhbU7Ha
	wE1mt0u7tzrO807jzVL8JdlW/3BlW4m42kUmWFGiM9gSyF3PX7gJQt/s37cJpBgMPl4QlahEmi8
	SNETKAy93mb1ESPEpVqyiqRN0R6F0/GEr9DLZDtuVRdkhZEcvYoqSA7sE1y364AMCr00p2qWmeh
	e3BMwIUU+BpFn/358JTET/gIeROz5cVApxVBUZKmMSMwoNFLrJ22E7tKf4yvsc4PbyTFNPr1LZ0
	XUYgUoTuKQ7XdGuoR74br2PFFRy09rSZQzL9wao9XkGGPYhtcsXdMrAnEIX25T86+rtFoQgYkkk
	mM9qJ4E7/oMXS/Fh2CcAPwNyYcnQ77qqEbRegHAsqwITn5MstwAQ5pO4FmSTTWFzQeJlSCZ8IM+
	0Lqg=
X-Received: by 2002:a05:6402:2809:b0:6bd:8508:1ce8 with SMTP id 4fb4d7f45d1cf-6c7c6e6183amr354325a12.14.1797289754141;
        Mon, 14 Dec 2026 15:09:14 -0800 (PST)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com. [209.85.208.50])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650fd4sm31978a12.13.2026.12.14.15.09.13
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:09:13 -0800 (PST)
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so36716a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:09:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGlOcKdxDW4cGpP3m42cdgqDjC3g1s5BOIdj2sx+Paz72kR/qZelE6m9QzvBkpU0MLPpa3mTPtx4P6clIwl0O7V@lists.infradead.org
X-Received: by 2002:a05:6402:c742:b0:6bb:82a:eb9 with SMTP id
 4fb4d7f45d1cf-6c7c5fdb4c5mr292523a12.5.1797289753457; Mon, 14 Dec 2026
 15:09:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
In-Reply-To: <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:08:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
X-Gm-Features: Aa3M54rrlXzloHepkaK1TiTCyOO6FWyUhzuCTx_wc7LfB3WdzqoVKydby9lXH1k
Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_150916_715461_B009C210 
X-CRM114-Status: GOOD (  24.15  )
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

On Mon, 14 Dec 2026 at 14:45, Christian Brauner <brauner@kernel.org> wrote:
>
> Great, if you're doing this I'm all here for it.

So the first prototype was a fairly simple python script that scans
the whole kernel from the git tree - so you can scan different
versions without checking things out - and caches things by git blob
ID so that it doesn't have to re-do all the work every time.

It takes under a minute to scan the whole tree (ok, my git tree is
always in memory, so no IO) to generate the cscope-like list of calls,
and then a few minutes to analyze it. Part of that is scanning can be
done in parallel, the analysis is single-threaded.

It took your known bugs that you had mentioned, and verified that the
tool found the bug before the commit, and didn't mark it afterwards.

It follows the known operation structures, and also knows about the
special seq_operations rules.

Let my try to make it a bit more generic - right now it was *only*
looking for that namespace_sem -> user access pattern. And as you
already thought, it didn't find any remaining ones, at least with the
normal call sequence rules.

(Note: that tool does not find stranger patterns like the ones we have
where we do token pasting to generate the function names - things that
tracing and bpf etc do, for example)

But I already made it find a few other global locks, notably RTNL:

 - getsockopt(IP_MSFILTER / MCAST_MSFILTER): do_ip_getsockopt() takes
rtnl_lock() and then does copy_from_sockptr()/copy_to_sockptr() on the
user buffer. This dates from 87e9f0315952 (2015, a fix for a
lock-order deadlock). IPv6's MCAST_MSFILTER takes only the socket
lock.

 - ioctl(SIOCGIFCONF): dev_ifconf() =E2=86=92 rtnl_net_lock() (which is
rtnl_lock() plus a per-netns lock) =E2=86=92 inet_gifconf() does a
copy_to_user per address.

 - ioctl(SIOCGIFBR, BRCTL_GET_BRIDGES): br_ioctl_stub() takes
rtnl_lock(), then copies the arguments in and the index list out.
There's no capability check, and the bridge module is autoloaded.

 - With ns_capable(CAP_NET_ADMIN): the SIOCADDRT device-name copy and
the ethtool setters. The capability is per-namespace, but RTNL is
still global.

So honestly, I think that tool is *already* better than hacking up
some random lockdep test and then running things to try to find them.
It found exactly the kinds of things I mentioned: random ioctl calls
(or getsockopt) that may or may not be things that then get run in
testing.

This is why I like a static approach: it may miss call sequences that
it doesn't undserstand when the code is written to be too grotty, but
for the kinds of things it finds it doesn't require you to know to run
them.

Look what it also points out based on reading your notes:

 - exec_update_lock: proc_ns_readlink() copies the name out with
readlink_copy() while holding the target's exec_update_lock. name[] is
already a stack buffer, so the fix is to move one line after
up_read(). Christian's planned lockdep marking of this lock would
splat here first, so he should know.

 - cred_guard_mutex, a regression from this year: 4a9b16541ad3 ("lsm:
hold cred_guard_mutex for lsm_set_self_attr()", May 2026, Cc stable)
wraps security_setselfattr() in the mutex "just as
proc_pid_attr_write() already does". But security_setselfattr() does
memdup_user() internally, while proc_pid_attr_write() copies before
taking the mutex. So the locking was copied but not the order. This is
exactly the "people keep reintroducing these" problem.

Let me see if I can make it something that would be usable in general.

               Linus

