Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08A2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DeB30eRJ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TDQBNIB5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=; b=DeB30eRJk/rolP
	9Kd3JEMPwipcd/SOnN26aHEH+PeaesO80KkTRU5ptTEZPAXd1yIIZ9MiUgnTSUC9lMkP1g7yAgjBK
	vi2TV42ZlSL9U2KrnrooiOmemIvl68BQxrckN2q+h8N5uE6xxVYMvIBoNXueW18wEqXU0k16prGNG
	ncMoHOvgEm7hYbvpTosVU/TWtGvqM7IfWaYMISuykVYvTNcZyN1qR7SVwIdAAc1pmJd0f0mh7ryfj
	gPoPCHDR78eGYvHdY2wPWaQLhVHG/I/qlEV6fvrKFc++xz9vBqHZKNPRCl7FMdp1KYycwIDgoJKyc
	KG2Ot+EjS5Gl7fHEkAww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBiU-0000000GuUj-3bOv;
	Thu, 17 Dec 2026 13:40:18 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBiQ-0000000GuTg-2qaz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:40:16 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-560369c1dbbso272911cf.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:40:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514813; cv=none;
        d=google.com; s=arc-20260327;
        b=E2osPdKA/ky5ItUWr7zKcn+pXoYGqGR5QMiEDDUnN/pZZlzhG7OL2OBJPuU51yngmU
         Uh5GgCOPeUgRR2teGs4PXGzj/eUuWXO8QsCHnflT/x5aligU1yVZjstZz1vWOTcTUcCG
         R5knk40vOp20mKE/Ss6kM6gGUxyEDEWlnAB5a9J7T2nPDPabFxkE3ifH74K5/EXueSch
         oIU9uLIO5eVISN3EkPDGmY1co4POFR3D8uc5pY+Fn7hYGaHrGjJDtO2/ZAw4+HkN5wif
         ha3vMms+9l0PgJfE18bkcwab4I+hR8gDkU0lLdbgVYyK1DssK1l5rbx3fZy44zznkFkN
         /GkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        fh=KRL796Y9BmmUNKfRdbI205lH6cwwCwnz71WW5CGvPz8=;
        b=kg7Wl0pWtJAE4fw4uTWdsh4sEjfoWwrG5ZJmtqas3HQ9ZIVy568itGAiTj77fGS0C5
         9TCdpTOhjhEC/8cX2BcDEOQ/HjJAlzqv16RVxjUONGxyP2ykpiVCqcpORQmWxsasrcIg
         coFsTVCRPF+X0MRKbio2+c+1YZy4qOXJ2vJ8yMd5y5FA8gNW53JM9PM7afWjMaCSPryK
         ClVaUFhfSHmlKX47Y/oE17rnb/GHjtvkpUFshI4Y1IlO4/qa/ejbCTNyG/uPZMFnLw80
         ORUblpovqyRGWSAj+Hf/ZpweHzl1jyT9/fxKHTvo29vlGettna2sQVXJ3e04nANzd099
         nMcw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797514813; x=1798119613; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=TDQBNIB5FD/yv1g8FMK+EcgdSPlDnUwtbxKeGc4sK7SaZLNVtdo/4y74omJ7w14DcQ
         m+o75kwqdLclljKaKC7Fs2YhfMshzFL9eCDB6hHaw4rHK+1bJDwRuldShtsgMc2V6b5r
         gzxZdj+FqaPfwnl3V82KEteLITS3z6lC7KM2+QQVErR4Y/pCP2yi4bCSr9J592Ook4N/
         Q/81fEYbZweyq6iw41JtczYd/+TNedL0AR6GW0hP5VQ22LOEeriwlpnkHDS8EkFSijZw
         qrxHTC1dPmj1//kqhB3Cm4/JJ+hIUh7LuMgrht5hKv/ZQzwefUCYhL4o5NW+h4iP/LYX
         bs5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514813; x=1798119613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53pB1k/ZtUufulsRlyjjtt1PsY6sYUcGFDecKISQxbg=;
        b=AfhwO0vOKNaE1ztdSHjhnHhk4z7jrnGZ8O/znGE0AjMBh3ydtT1nAcCGY3ods0m2L4
         7Ybq2/RkS9bsteyio5zr940iJk0Kckmqi3GBLcXO0KrYGfQ3TPc60fG+a7wtOu2xqJOR
         O2TIkhsNS4Nq86q2WyoZPAhs17FBc+nO2wGiEDdWG56Y3FsoucYGb8SgenzaxZaHMbsx
         vDRHrYkuzuwePPd1KgVeudO0BUhZy3vhibgqyaMQ9KSn825/Fijr3b7HUt7XWIGEAiYR
         ffOFseuKk5HC+YiFNA7/bgKqnvrL5qNCWqJD8yACGEbBt5/Q7Bfdw9pdDcOPmWiMUKWs
         Abww==
X-Forwarded-Encrypted: i=1; AL+hErFyoldy+NkyVLZZsMEyXckVOmePdX332Z0pk2ERVW3pThG0jnK+mQDVxTtYPfeNYYKPE2zVLNS5b9MdA77IStUL@lists.infradead.org
X-Gm-Message-State: AB4q+uFPR+Ta8pi6XZBnA+43sEyahtnWM634XxBvxq6qRi3Egb33I/Xm
	1nyH8qLcjj7t5opUfGulXVlwBF1XBvZ8e+k2hTpZdPze3YYVghn0S+FJBMVeuE3B0rm7wx+S3FO
	+UYi0T/q6JIz49C22Ymhnj7CahylarbV2qlS2l/i5
X-Gm-Gg: AZFdTZfy27LMg8ZPDzE5MV6OdAFxHeLJpjrOr0LaZNf/1WEeaplyqJfakA/kiBlcKEN
	PUzl4p3BCwZ5t3877/oaYyMDwQeAyu36yiE83L3XdkQLB/uuot5RJIhU8Qs1WYlobcCoGSXqRqm
	38IBZVOx9Jce/dezA0Tzt9fJp4Dw3QvZByhRkC+elfqDX5ZT6IcHrSEG3Xbn6LHxNbF6/mYg7lq
	i59EJqGr5+1oMBKkZx7jPAz2Dr8UVJrUuIIDQZi18BwbHne4S1q8YgIp6kaWV7Xb9OLKH8FzGMT
	cSe5rVReGH0qLiaQwkaKbCfg/UikrtOFS3S0VCHzJ0SUX7rQGlp8pKXgkVF3PahthCOSEipdjuc
	GjDYLIYQJTwRR9Ql+/GrXGe0QPfsaDEyhZ1zPQ+ktnEA3abtLLc6I+kHjrw==
X-Received: by 2002:a05:622a:5c10:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5604a199a65mr11601241cf.7.1797514812594; Thu, 17 Dec 2026
 05:40:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com> <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
In-Reply-To: <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 05:39:59 -0800
X-Gm-Features: Aa3M54q_IzCpwNPkkOYKe36jdV9YwGkMFADHtbKF2CdA2RIavb7Oka27OicZ_io
Message-ID: <CAP-5=fX4vh-Y_7MY1++avQPveJhT-+qQu9HiEGDid6M3EfPSkw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Mark Rutland <mark.rutland@arm.com>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, rostedt@goodmis.org, 
	jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054014_787966_A9B069F4 
X-CRM114-Status: GOOD (  29.68  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 1:22=E2=80=AFAM Mark Rutland <mark.rutland@arm.com>=
 wrote:
>
> On Wed, Dec 16, 2026 at 09:59:52PM -0800, Ian Rogers wrote:
> > On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> =
wrote:
> > >
> > > On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > > > Overview
> > > > =3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > > C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF C=
FI user-space unwinding
> > >
> > > Stop spamming!
> > >
> > > You're sending a new version every day!
> >
> > This follows up on today's SFrame meeting and was requested by those
> > attending. I'm happy to drop you from future emails.
>
> Ian, that wasn't a universal sentiment from the people present in that
> meeting.
>
> Steven had said that since you planned to delete stuff, it was worth
> sending a new version with that deleted before he would review. That
> didn't need to be *today*.
>
> I requested that you wait until January, given that people needed time
> to ingest the series, and it would trivially take days to go over one
> version of the series.
>
> Going forwards, please wait. This is on my queue to look at in January.

Hi Mark,

When you expressed this in the meeting there was general disagreement
with what you said and people said they'd prefer I didn't wait. Given
the limitations for your/linux-arm involvement on this series, I'm
happy to drop those parts of the series going forward, making ARM
support a follow-up item. Let me know.

Thanks,
Ian

> Mark.
>
> >
> > > From: Documentation/process/submitting-patches.rst
> >
> > You are quoting guidance on resubmitting the same series or pinging
> > reviewers about the same series. This isn't the same series as made
> > clear in the cover letter. Indeed, your quote above shows a differing
> > number of patches. Anyway, don't let the content of a series of
> > changes get in the way of wanting to shout at somebody on LKML. You
> > may want to watch the youtube talks from LPC on AI code review where
> > the expectation of slower feedback was called out as being
> > unreasonable.
> >
> > Thanks,
> > Ian
> >
> > > Don't get discouraged - or impatient
> > > ------------------------------------
> > >
> > > After you have submitted your change, be patient and wait.  Reviewers=
 are
> > > busy people and may not get to your patch right away.
> > >
> > > Once upon a time, patches used to disappear into the void without com=
ment,
> > > but the development process works more smoothly than that now.  You s=
hould
> > > receive comments within a week or so; if that does not happen, make s=
ure
> > > that you have sent your patches to the right place.  Wait for a minim=
um of
> > >                                                      ^^^^^^^^^^^^^^^^=
^^^^^
> > >
> > > one week before resubmitting or pinging reviewers - possibly longer d=
uring
> > > ^^^^^^^^
> > >
> > > busy times like merge windows.
> > >
> > > --
> > > Regards/Gruss,
> > >     Boris.
> > >
> > > https://people.kernel.org/tglx/notes-about-netiquette

