Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B20606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XGiDqyhe;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IQ2TGCDK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=; b=XGiDqyhe6tIinR
	QE8MwppCWNj1O+Narp2BILWG0Zhb7aobzZRubcZJXQUUQ+vOJ7tlZb2UyZe4TF2uEd5HQNG9rIEHG
	bvk/B2Zu2b0aTOfFJ6BqCBkDdk6hoV/eCe/4xH991re6HE8SM9dIvT+8L+Yt11jLW8vX9142Nw8L0
	ab0HtzsFlFcwDz85FLfEecJ1vYs2lzEx+9MO0bw7czNEL9Cb5wSjopWBElrXekFtzgPp0Cexg9DuH
	6l1Dw9T9jucZ5gpY5N0jM6CwqFkiDEBpE1uXbVq8AhPj7ruwmCxUAqZ5DlI6d1ceeaGfmmoicLPLH
	vjlXvE9nz1M67zBH9WzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK2Q-00000007B4f-2EwC;
	Tue, 01 Dec 2026 09:20:38 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK2N-00000007B3j-0vPE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:20:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796116834;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
	b=IQ2TGCDKJGVnmP/1kmncgz6YI3OJNKPpPlngd1MGIit4nJ6wxUPyOsTBHwEWCwWr7SmYv9
	oTVUVBtf/+4VfsRfNJx1Q1Xx2/9u51i19ZdQf1zZjTL8qysZMSQF6w/kleuG2ugFbq6HzD
	9T399S9Ec4QkX/yHe7L6d+WT4YSByso=
X-MC-Rep: binary re single
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-16-USM-JdSNOBqR-_ZbJGD4Ew-1; Tue, 1 Dec 2026 09:20:32 +0000
X-MC-Unique: USM-JdSNOBqR-_ZbJGD4Ew-1
X-Mimecast-MFC-AGG-ID: USM-JdSNOBqR-_ZbJGD4Ew_1796116831
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3adfb744fe7so6150431fa.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:20:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116831; x=1796721631;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+HTjXX2iWPcMY39VdUYwt/i2rfqrA9KYKnmTG0NdLsE=;
        b=F1WUOFRgIFDayXXfxSKTOZC9mBah6BoNPWyaZEsph3GDX4CwMwUjYt49J44U1QYuZU
         h1uvWNLXZMrHduqyT7a/e73yyKtsb+TaIqQTGET2HZDFQBeyuR9KMgjbOQHuyw4fl6mv
         X4pkt4V+fQHPPjSC9eA16naTpVwmO+fOOevRY95jFjkh0jw3nov/SAyMPMfcLMbG5OY/
         guq7t5LUkcMRYpjO8ERkojUo/H5E4mG3mY3/m7sGrfXG+2Ah5Hhge77nHOdeuLXvMvlG
         pBcNWRTLm/3PHhFmrCyCd68+OhCCAdKGmXZOa/Q5f6dS52YVZW/hSUi3prQCiHFl6T8D
         e5cw==
X-Forwarded-Encrypted: i=1; AL+hErGcMvBqEqn+LT13PYhr25/fwgX/d+zustnvmkrKQE6ztViDnGI4tDbFyUYX0FXgTUai1njOwHruDZvFnIl1MmrR@lists.infradead.org
X-Gm-Message-State: APuU4Z+JDTnHSga8I1Knk+mGWNiHGtOwj/RVC2vHpKLrvJ59svgJapRi
	4UALwSlxsnsjOtkAv1Fc3ttcNx3770dTKSrHK1d1Qimc74xHdYJULHn2kpDzSFK7qcOI+7sxBXV
	W4in7Z75FoNtnVi71v3iXaXIN+IFOv7sKE6xaGhXyG0tTMyDtGHefvoENlkwgNkYs7UXJfqIiJW
	W5Nk27g0ICpwlWV9EbRcpR1boudahJb/kqjZXsmFSLN7IWLgG2V9I=
X-Gm-Gg: AZFdTZelWqX+8R1ghTIFMOdTWRPnuufpvRBjJmPRyiax/KtczdYS2DncbqBZNdszsuf
	EXsPuQ7xHjG3Fsln9qtAWn395z/uZDHdDGnSpNeLgPxPDnQpgg6j0wCqViOXNUis+RbS0bnWI4O
	UltsV7S2EFMlEoY6zdEHbEXecrbwF9TDojHr67YgRnUWpgRnsfoyZS+44H
X-Received: by 2002:a05:651c:a110:20b0:3ae:1073:570 with SMTP id 38308e7fff4ca-3ae7f7cdcf9mr78694361fa.0.1796116830733;
        Tue, 01 Dec 2026 01:20:30 -0800 (PST)
X-Received: by 2002:a05:651c:a110:20b0:3ae:1073:570 with SMTP id
 38308e7fff4ca-3ae7f7cdcf9mr78694201fa.0.1796116830307; Tue, 01 Dec 2026
 01:20:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261015113738.435986-1-juhee.kang@redhat.com>
 <a626dba9-6aa2-4cf9-883d-8c6f94770d6c@oss.nxp.com> <CANBgpCxKYVExEgpS-8PqWqHvXV1nkF+1CzekQKnHGsTJCq7WKA@mail.gmail.com>
In-Reply-To: <CANBgpCxKYVExEgpS-8PqWqHvXV1nkF+1CzekQKnHGsTJCq7WKA@mail.gmail.com>
From: Enric Balletbo i Serra <eballetb@redhat.com>
Date: Tue, 1 Dec 2026 10:20:18 +0100
X-Gm-Features: Aa3M54rh7QVbbNwyPhvnnZAR8gDPHmX3gYTsK0Su87a706M2wK5hPsVdH473_Jc
Message-ID: <CALE0LRtFNdL=4rvRUU7sMFJQw-9bSUtBH_T2yZdGwTY2p7MDFQ@mail.gmail.com>
Subject: Re: [PATCH v2] clocksource/drivers/nxp-stm: Register sched_clock once
To: Juhee Kang <juhee.kang@redhat.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	NXP S32 Linux Team <s32@nxp.com>, Dustin Black <dblack@redhat.com>, stable@vger.kernel.org, 
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9ON4FVBH-isO25ZHB4-CybrPH4GXRGcSEa8woKuyH2I_1796116831
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_012035_331826_8CAFEF2F 
X-CRM114-Status: GOOD (  30.93  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, Nov 11, 2026 at 3:20=E2=80=AFPM Juhee Kang <juhee.kang@redhat.com> =
wrote:
>
> Hi Daniel,
>
> Just following up on this v2. Ghennadi reviewed and tested the patch.
> Could you take a look when you have a chance and let me know
> if anything else is needed?
>

I tested this patch on an S32G board and confirmed that it
successfully resolves the timestamp jump issue.

Tested-by: Enric Balletbo i Serra <eballetbo@kernel.org>

Best regards,
  Enric

> Thanks.
>
> On Thu, Oct 15, 2026 at 8:40=E2=80=AFPM Ghennadi Procopciuc
> <ghennadi.procopciuc@oss.nxp.com> wrote:
> >
> > On 10/15/2026 2:37 PM, Juhee Kang wrote:
> > > [You don't often get email from juhee.kang@redhat.com. Learn why this=
 is important at https://aka.ms/LearnAboutSenderIdentification ]
> > >
> > > Each probe updates stm_sched_clock before calling sched_clock_registe=
r()
> > > again. The call then subtracts the counter value saved during the
> > > previous registration from the new STM's counter. If the new counter =
is
> > > smaller, the subtraction wraps and the timestamp jumps forward.
> > > (e.g. from 0.4 to 32.9 seconds below)
> > >
> > >   [    0.403653] sched_clock: 32 bits at 132MHz, resolution 7ns, wrap=
s every 16243448316ns
> > >   [    0.404056] clocksource: timer@40120000: mask: 0xffffffff max_cy=
cles: 0xffffffff, max_idle_ns: 14456668980 ns
> > >   [   32.890509] sched_clock: 32 bits at 132MHz, resolution 7ns, wrap=
s every 16243448316ns
> > >   [   32.890882] clocksource: timer@40124000: mask: 0xffffffff max_cy=
cles: 0xffffffff, max_idle_ns: 14456668980 ns
> > >
> > > To fix this, register sched_clock once at the end of the first
> > > successful probe. Clocksource and per-CPU clockevent registration
> > > remain unchanged.
> > >
> > > Fixes: cec32ac75827 ("clocksource/drivers/nxp-timer: Add the System T=
imer Module for the s32gx platforms")
> > > Reported-by: Dustin Black <dblack@redhat.com>
> > > Signed-off-by: Juhee Kang <juhee.kang@redhat.com>
> > > Reviewed-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> > > ---
> > > Changes in v2:
> > >   - add the comment
> > > ---
> > >  drivers/clocksource/timer-nxp-stm.c | 13 +++++++++----
> > >  1 file changed, 9 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/drivers/clocksource/timer-nxp-stm.c b/drivers/clocksourc=
e/timer-nxp-stm.c
> > > index 6fe098a4a33f..23b2d44e4b78 100644
> > > --- a/drivers/clocksource/timer-nxp-stm.c
> > > +++ b/drivers/clocksource/timer-nxp-stm.c
> > > @@ -211,10 +211,6 @@ static int nxp_stm_clocksource_init(struct devic=
e *dev, struct stm_timer *stm_ti
> > >         if (ret)
> > >                 return ret;
> > >
> > > -       stm_sched_clock =3D stm_timer;
> > > -
> > > -       sched_clock_register(nxp_stm_read_sched_clock, 32, stm_timer-=
>rate);
> > > -
> > >         dev_dbg(dev, "Registered clocksource %s\n", name);
> > >
> > >         return 0;
> > > @@ -473,6 +469,15 @@ static int nxp_stm_timer_probe(struct platform_d=
evice *pdev)
> > >                         return ret;
> > >         }
> > >
> > > +       /*
> > > +        * STM counters run independently at the same rate. Use the f=
irst
> > > +        * probed instance for sched_clock to avoid timestamp jumps.
> > > +        */
> > > +       if (!stm_sched_clock) {
> > > +               stm_sched_clock =3D stm_timer;
> > > +               sched_clock_register(nxp_stm_read_sched_clock, 32, st=
m_timer->rate);
> > > +       }
> > > +
> > >         return 0;
> > >  }
> > >
> > > --
> > > 2.55.0
> >
> > Thank you for addressing this issue!
> >
> > Tested-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> >
> > --
> > Regards,
> > Ghennadi
> >
>
>

