Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F174B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YS3enHL6;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kOuZ+cZV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NqXsQn/s3xJaF+8/Moy0kR/X4J4kNToUycF1dUlWBdM=; b=YS3enHL6MX7LzMxK60679E8xd9
	OPfeJWgiV5yFpmMsbwgahUPAodDQEo8B6DikmeKZLqjWgpVi7dlYDjinrvfEaPdz3NhEtlMxdAMRp
	fZuoPapJt+gXKQd0hqHTf1M4Nh7oYc0SwZlWviYzLQkNOenA/bh+VN15VgYR9PWC3YDMXdB0DllhW
	AvcsmealvFVwEpyFbUZrTiEU6J2MBfFBQ2sTMK/h0g6KCHUHaf33ahd2xPPZl7ODVj9YZ5wI2pDhc
	lfSEHpJGVSJ1IntAKKg0uyifCuZ1xdwMLPsQpKWG0ZNq/bkBL/Rc/pZ85Y/hwVXusm918rO3Xm8Rr
	5ExnQHyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7gd-0000000GC7O-0ffj;
	Thu, 17 Dec 2026 09:22:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7gZ-0000000GC6j-2kDO;
	Thu, 17 Dec 2026 09:22:05 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 74B141476;
	Thu, 17 Dec 2026 01:21:59 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BA16E3F86F;
	Thu, 17 Dec 2026 01:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797499322; bh=5kQgXnV12jayKpaKjdItCvJTCLJkdEVTKyl2g/HFouw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kOuZ+cZVVDXdlq99WtC6VU4Lp8MHLRiTK6Z3lT2lDXnt6Kf0JtyYsUfqif4QmFs7s
	 uVYz2DKO8KtR4k4yJ+TXKGP0Bz/ye3tafdoD00ikkAyJ4mUqKoFJ9xxlmBDQ+lMj0V
	 OPmft+G78R2K9zyFjqrF4mlmp2hiVcjsuo5RBxFA=
Date: Thu, 17 Dec 2026 09:21:51 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Ian Rogers <irogers@google.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com,
	rostedt@goodmis.org, jpoimboe@kernel.org, peterz@infradead.org,
	mingo@redhat.com, tglx@kernel.org, dave.hansen@linux.intel.com,
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com,
	will@kernel.org, linux-arm-kernel@lists.infradead.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, linux-riscv@lists.infradead.org, hca@linux.ibm.com,
	gor@linux.ibm.com, agordeev@linux.ibm.com,
	borntraeger@linux.ibm.com, svens@linux.ibm.com,
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com,
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org,
	arnd@arndb.de, linux-arch@vger.kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org, acme@kernel.org,
	namhyung@kernel.org, linux-perf-users@vger.kernel.org,
	wnliu@google.com, dylanbhatch@google.com
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space
 unwinding
Message-ID: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
References: <20261217054630.1711222-1-irogers@google.com>
 <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_012203_873008_E5462E18 
X-CRM114-Status: GOOD (  22.42  )
X-Spam-Score: -4.4 (----)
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

On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 9:52 PM Borislav Petkov <bp@alien8.de> wrote:
> >
> > On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > > Overview
> > > ========
> >
> > C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
> > C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI user-space unwinding
> > C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
> >
> > Stop spamming!
> >
> > You're sending a new version every day!
> 
> This follows up on today's SFrame meeting and was requested by those
> attending. I'm happy to drop you from future emails.

Ian, that wasn't a universal sentiment from the people present in that
meeting.

Steven had said that since you planned to delete stuff, it was worth
sending a new version with that deleted before he would review. That
didn't need to be *today*.

I requested that you wait until January, given that people needed time
to ingest the series, and it would trivially take days to go over one
version of the series.

Going forwards, please wait. This is on my queue to look at in January.

Mark.

> 
> > From: Documentation/process/submitting-patches.rst
> 
> You are quoting guidance on resubmitting the same series or pinging
> reviewers about the same series. This isn't the same series as made
> clear in the cover letter. Indeed, your quote above shows a differing
> number of patches. Anyway, don't let the content of a series of
> changes get in the way of wanting to shout at somebody on LKML. You
> may want to watch the youtube talks from LPC on AI code review where
> the expectation of slower feedback was called out as being
> unreasonable.
> 
> Thanks,
> Ian
> 
> > Don't get discouraged - or impatient
> > ------------------------------------
> >
> > After you have submitted your change, be patient and wait.  Reviewers are
> > busy people and may not get to your patch right away.
> >
> > Once upon a time, patches used to disappear into the void without comment,
> > but the development process works more smoothly than that now.  You should
> > receive comments within a week or so; if that does not happen, make sure
> > that you have sent your patches to the right place.  Wait for a minimum of
> >                                                      ^^^^^^^^^^^^^^^^^^^^^
> >
> > one week before resubmitting or pinging reviewers - possibly longer during
> > ^^^^^^^^
> >
> > busy times like merge windows.
> >
> > --
> > Regards/Gruss,
> >     Boris.
> >
> > https://people.kernel.org/tglx/notes-about-netiquette

