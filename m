Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DBC606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 03:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xmRqpxnL;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=jk1w69Sy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=; b=xmRqpxnLZNjy8jz0j/TGZCGB5x
	NUAf0I4gCG5k1LrNxhtt6COhKqtc39jeIRSw72mfRsU0OQC+t/sHVK0rpkJ2pbO2/9Ml0CsUn2zi7
	v+Ub2KBn3ehwHl//K1AWEuDVz+njV5pxodg4izwUf5t0apN6N1DN4ZQLVn9puXVz9o3nu7vZ/D1Lk
	lo+pF0XRp6xWO26HYO/AlxSU5KF+SbhquQ8MVg8uuAqLUHbg68rNKoSZFqm5Stdzip4mq/UzKcd8F
	AL5OkGzgfLtJ2VPY/fR0zEPnB0vjrDrAMzRY2QuYTOntBIrP6HCxpteWmWxlT6rcEKlsyp8ixId9o
	LifDnXJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi19C-00000001VJd-2KZM;
	Mon, 28 Dec 2026 03:11:42 +0000
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi199-00000001VJF-1qfo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 03:11:41 +0000
Received: by mail-qk1-x729.google.com with SMTP id af79cd13be357-95157d59e0cso547817285a.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 19:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798427497; x=1799032297; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=jk1w69SyVLjAgriQmF4N0OzHLx9d4jlpTAGpxKSWUUCmEaLF2NKIOKU05cwl2ihIUb
         WXuM4GtvAe7sZLASLbJejAXvICauHaQTgwcgEIlDGtHWcHAA/a0Y0Y2OJJUMlbnape9R
         skAOIl73jQra7zjqMslbqt9PHnXeHRmpDw72p0Xxzfzzaouda6HVdB0U+bgTq0M63E5b
         qSWc7xf9eDZY1204YQJeEBEGYzq9PaE+WHAWjXocsg8+zeqezbWnpYdBtSkVqWoDnYFa
         /QPh/WD6QNsYoo4FeIwwUiskZkWvD+XigAeldA00U1Q68CNea/BS3esbT0DuJ7qkobhR
         vJ2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427497; x=1799032297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=WEDhPw4GcYsNBHlCDX7PZ0n+vuF6TOYEPTpGH0SmqBSMUepuQowpHMR8mVCND65iQE
         D+aITzvQLIax1Upm72a7ZJEsoBiZP3nSBI973ZJTmqvyJKR1rIeq00+O9ikE0UGaCgod
         IUiVr+Qi0EBn6zW15dvd3wT02oLj2A0yKGs8zErGiQJh6Ua7O+sUHjCN7+ws6/uYbzGH
         dEhQaET1VdkV0bQontlWuKWjSJ/cA7tFMZXKBTojfYL3xvyI7ULv47c2BLSv8ulcdllN
         Najl31mwx/Vp1Ez0Nxp60w+hX2no4W1nDei/6laqioEEbPh49FK0xiEsbbbPEW8w4SIC
         PVcA==
X-Forwarded-Encrypted: i=1; AL+hErFxvB5hatOMhUoQ11sm+16P6ha2TQQ+QTHs2f+e6BsaglWice+0MOHbXWihHFFB9Paj1+Yw9JJHAyVMHJsLVaXs@lists.infradead.org
X-Gm-Message-State: AB4q+uEvZ5AKAeAdYPb2HqHI4qb5gpzVsGOGKIdl0T1I7AliRGV4F/Hx
	VYiYxSIkKPX4xdL45inzPfYsGw4FhIt20Hlngw/osAKZor94s1gX04vB7wmgEiIo5dBgcKhF8tB
	fB67Zc8DS
X-Gm-Gg: AZFdTZedE39pCN83ewLizOTEtlCR2IRByyYRIexzn5T68WDENRKPMHN/ZPZhE3CgQ4F
	6+Mk82yQeJgkb16xa8RllNg9tf+sPj0zVqSXVOtxRjqSYmoADUj4V7QaszcncVuo3UhZjLrI2hq
	/pAOheqIhxzoWJtemdijsUFSHAgKFqLQ+O1NzP/0bYV8ovIGgTrU0mB1ApUlboPJ/e3ZF4/0mdu
	adbWyyy1nIBM0O4TwM/PYRuiALJw7va1R8ufOBzRJqwGdU/ivzHN2nIIp9f5UXyiPMfl/eqP8IF
	o+vV/a14B3PJAhIGngXROfbyz3mv6b+vELnQXXZ+MJKZ3Usk0j2Kk3Pw/ahjPUf2Kh6KDBEXeWm
	hanSBO7BBdPNEXOPhVQkN4AEF5bIPRzC5RPZvfCtS21uWrS3QNywZQozIFZKFLpR7WjbFykIWPe
	fGnxfocZpf0+8vPfm7ZEC7N58yN7lIj1HCYBp4XQzZQPAzcDrtKcxAli1HY8lXsBjGkS5pPzsX9
	f368vKf9OY7mkri2E4kQbU06ect3V06Z+F2rctLTjS5+KsHjjrxMOZDrWslYrOmmtaHi7AA7Tgy
	GAmdV+fQOkk+jxolEMHhAeH1Lwj5L5s5bPz1Lg2HBrTasB19E6g=
X-Received: by 2002:a05:620a:2a12:b0:94c:b4e5:a911 with SMTP id af79cd13be357-95627842395mr3151530385a.8.1798427497356;
        Sun, 27 Dec 2026 19:11:37 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm2085666685a.32.2026.12.27.19.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:11:36 -0800 (PST)
Date: Sun, 27 Dec 2026 22:11:33 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org, Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>, Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>, lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
	linux-arch@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, netdev@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>
Subject: Re: [RFC PATCH 0/4] rcu: Order initialization before the stores
 after rcu_assign_pointer()
Message-ID: <33e532e7-3c75-4fc9-b5e3-b42369321419@rowland.harvard.edu>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_191139_819307_157077F8 
X-CRM114-Status: GOOD (  19.85  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 03:32:22PM -0500, Mathieu Desnoyers wrote:
> On arm64 and parisc, the memory model allows an RCU reader to see an object
> before its initialization. The reader would then follow an invalid pointer,
> and could crash the kernel.
> 
> This needs an updater which does two steps in the same critical section:
> 
> - it publishes an object with rcu_assign_pointer(),
> - it then stores a pointer to this object in another place, without
>   rcu_assign_pointer().
> 
> rcu_assign_pointer() orders the initialization of the object before its own
> store, but not before this later store. These updaters do the two steps:
> 
> - RCU lists, when an entry is added and the entry before it is then
>   deleted: sctp, nf_tables, mac80211 and TCP congestion control.
> - RCU lists which are also read backward. list_add_rcu() alone does both
>   steps, for ->next and then for ->prev: the namespace tree.
> - rbtrees, when the insertion does a rotation: xfrm and nexthop.
> 
> Only the list users in networking and most users of the rbtree were
> checked. Other code can have the same problem.

It seems that things like list deletion have other problems in addition 
to this one (although this is a particularly bad manifestation).

For example, suppose you have an RCU-protected list containing A, B, C, 
D, and E, and you do:

	list_del_rcu(D);
	list_del_rcu(B);

Naively, it would be logical to assume that a reader traversing the list 
could encounter A, B, C, E but would never encounter A, C, D, E.  But 
the unordered stores used by list_del_rcu() do not guarantee this.

Maybe a better solution would be just to use store-releases in 
list_del_rcu() and related routines.  What do you think?

Alan Stern

