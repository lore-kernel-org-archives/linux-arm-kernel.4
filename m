Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3076B606A321
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 06:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ZgyTJ+g;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T15kNjlP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=; b=4ZgyTJ+gI1ObWL
	oBbrxqRTGYE+V2myMFmiljNV7Tgq1xEfthHqvDj9pJiqtuh4CDKjI+8CfCJfwa1rvFS7oyjnDozVU
	kZEqnLDf90zADAvSKFKgC0iBG4OvCrSooFDS44NQGySCyRTls3eVQxxSbeEK+/fDfHf+mofzLEVXp
	NtaVK+7jEGf/bzyMEOSJ1kYUQfWq1q+MReTNrw/QqFa1LQGv84uV5+mtzoyxZjeVyprI76CSNvf4E
	bgQFILYRyFSRG4W3d1rah+3P78N0JYIARiQj+jkvItifQ7laa5gIk4Fk+xsavkM/mT1nzLkvrjR6Z
	JQlsE/xkjO/UfxmyX06w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4XB-0000000FpSA-44Ax;
	Thu, 17 Dec 2026 06:00:09 +0000
Received: from mail-qt1-x834.google.com ([2607:f8b0:4864:20::834])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4X8-0000000FpRT-2ai6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 06:00:08 +0000
Received: by mail-qt1-x834.google.com with SMTP id d75a77b69052e-560369c1dbbso180311cf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 22:00:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487204; cv=none;
        d=google.com; s=arc-20260327;
        b=ZWPzzZCNq2iaR7Mv7Lk5G4kz+hyUG1kOguI0TSUEgRnB7dXQCddLtFMWClVksyweNp
         iDmB1IMnNIkMhLvSYGnnxO3tDFczIiQxtKIIFx3S3+TY+aSQGBLcVpNVxID7MWgfLanL
         lL2bdvt7kvwDNU7wVWzo/Usvc25GsYUaOyzApQA7TGVe+OCBwG1SfOfgqwHfeMHHVH1W
         V5XmW5AX/9zVTD1fhNH2SHcREWokYUWCt0p+3J5qPVSH0A9kfDY4ijwubwKeTJo5SOpw
         ek8drfQU3wS+xk52JbXcdTvjyPPtVZAdGrKN0zlR2KBH7qy0LEWdu2IJYO4kKlfGJ5U8
         pkog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        fh=mJ4OTsjgKR4ETBgSEdCyOQ6Spj8VNXiLOTIq70tFjrA=;
        b=S7ySzhxU00xQ701koQXYQmb948KyBNTnYmJvqSOyj+nJ8ySObA50eLDB+omEtPXOY3
         TmNsBJRQgie/Ahs/LNfIJUJ43MSqvFyxYunu+t91U+l5QOL3DHVl0qvcNKiMpBqYEkfN
         OBLpuwSft3DGPP4mjeAjZ7U48Mls53I/KSZnOklv3fCCXGJ+8AaK1dFT5R5hUq1y92qy
         CnqLBYQfgNfuUYH0KJyE1R1WgT0AJflVNUqiIGu5akngCgM0sARA4jmE+EFXR0VTgCQ4
         rD4u+9Tb+RBZ91JHoQFbB//t5xyN2pCmqNBmnmRNt7YD2TJfZ8E/TlOuPfJHVCuiITVW
         hKXA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487204; x=1798092004; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=T15kNjlP+Y0CwMHGaASKmRXf8CUeNGoFfkeezuPLjkIWOWF+eWSc3bPAaRMAG7Odq/
         AeLiYq9jJIOH0BKCiSElrclmZle01JQ632AaWD/IWbaLm4lkIpdDP7da/A0uZ9LCjFsM
         Gepg+DjPcp18+Md4bAllKAb6zOzYbkHASSgRSq7w8GXHqyYtWHtnGTR/XdVzHlcAbe37
         k3SW1KmWKtDBjjA/cg14pRAltb86gXkBth9n4tGPHyb2ae/HQ18CEFziI6z8wf33Zq3v
         hIHcEMtwf0h/v8erws+1FsVTTVNk/Gqh2X0xdr9zdUQT16WRLhLqMW24Q4HWrvLHPQHB
         UVuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487204; x=1798092004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=0HQsEgH8HrVRzyUWkxXkGt2mcAoi4tPV3/vcxUbN7Z6vMAjaGFfnm0iE3gw5YN4fOD
         pDFgjcJTDxrXp8Yuvh3wjxJLInlKAYZTXizVUXYtWYiHEI730SGkMUvNYuCCnQ4gTDCu
         xhRwldvjISe/4yXASFq5nQyEkYVy5WFdCeEP8Jg6ZOvYXrXjyrn4oorBxzBY0N2jiIJF
         Ko9aMJAlcHADlg4EThSq4uSFvTCDVbK6AndNsNX0liGHUwVg3wZBVBhqRbYxUgdurgRe
         y8h61kY91PX6ILmKXtBI+F+hIXfwaaM2kfwK2DVRAvhocFRofrk2OJRvlT/Tvh3T/QYj
         4brw==
X-Forwarded-Encrypted: i=1; AL+hErGDyq7+ffNFtc228m3+UCBdGXfjh/zwQTB6BwMuIwHTtdMd1PKBjSvaH1euDzJ2BJ798P2k9kbHxsHFJ9zCgeAE@lists.infradead.org
X-Gm-Message-State: AB4q+uFo3hg5x5mZ/Dqb4ot7MSJOGay3zKM5j8rpDzBi4254EQ10ABb3
	EYGmlUz+vOCS06zyyndDOBmbckDSwv6Peeoqb7plKkIeVwvkHkZteDZGyx2wbgKlBqOFu0d0mLJ
	QV+mPaj7OGa5RTR4MxH9FW0UnI9mRUIzbk8dfjtBt
X-Gm-Gg: AZFdTZf6/w1XR7Q+jQ9KvyfqkOdBMXtnYYIsUH872df7ylbCHwGukUWa3zZeo4hDUDP
	Cv86u6CN7yCZ85F/rAOwIlcY9v6Zkir31RU8OCAMRuwl8Z73R7UlRXN5mhOnSVFNqIUveDlPezE
	tAbmzS9xCYhYoQk3flXIq5rE/xoupq89LWb5oWKcOarpR+ZGYmBj+FQsy4liAywl22LXlEKIAUZ
	O5gxwMdTrTXVEnJrENWQddUjBEaSaU/T8qSq86kYmqspJDysREO21+Vmx0m8A9SFZ3BBncrruPt
	W83tQizB3VlrC4Zeepb/agCvgEcpQMCYah4njp2xf5pRnfb8Llv33Ad1iGoYElZWWVu/qftX4bi
	jJ5i/V4oWE7Vjq1rhZZKMkE/voih6ZhwOSh0S4Z5Yate5hSnKMF8Q4ghyAg==
X-Received: by 2002:a05:622a:410a:b0:560:2907:1a61 with SMTP id
 d75a77b69052e-5604af6eecdmr7323851cf.31.1797487203609; Wed, 16 Dec 2026
 22:00:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
In-Reply-To: <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 21:59:52 -0800
X-Gm-Features: Aa3M54pbfH-qHn3TWg_3psMmlg-B3dGPjeE1zSB75wh8o4wIjuRaQELFJ8zBVEE
Message-ID: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Borislav Petkov <bp@alien8.de>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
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
X-CRM114-CacheID: sfid-20261216_220006_678346_50FD8A66 
X-CRM114-Status: GOOD (  15.43  )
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

On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > Overview
> > =3D=3D=3D=3D=3D=3D=3D=3D
>
> C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
>
> Stop spamming!
>
> You're sending a new version every day!

This follows up on today's SFrame meeting and was requested by those
attending. I'm happy to drop you from future emails.

> From: Documentation/process/submitting-patches.rst

You are quoting guidance on resubmitting the same series or pinging
reviewers about the same series. This isn't the same series as made
clear in the cover letter. Indeed, your quote above shows a differing
number of patches. Anyway, don't let the content of a series of
changes get in the way of wanting to shout at somebody on LKML. You
may want to watch the youtube talks from LPC on AI code review where
the expectation of slower feedback was called out as being
unreasonable.

Thanks,
Ian

> Don't get discouraged - or impatient
> ------------------------------------
>
> After you have submitted your change, be patient and wait.  Reviewers are
> busy people and may not get to your patch right away.
>
> Once upon a time, patches used to disappear into the void without comment=
,
> but the development process works more smoothly than that now.  You shoul=
d
> receive comments within a week or so; if that does not happen, make sure
> that you have sent your patches to the right place.  Wait for a minimum o=
f
>                                                      ^^^^^^^^^^^^^^^^^^^^=
^
>
> one week before resubmitting or pinging reviewers - possibly longer durin=
g
> ^^^^^^^^
>
> busy times like merge windows.
>
> --
> Regards/Gruss,
>     Boris.
>
> https://people.kernel.org/tglx/notes-about-netiquette

