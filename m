Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722B3606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fanmgnaC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgLexuFV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=; b=fanmgnaCseHd+u
	tyG58bYqO2pBm04+R0zP00/K5BvouwFfOja842e9RniGvesa5qvReAUq33gJHUojdimIcjVARSw9o
	pf1eG7hSKcFpaUsdnf8HHw1VwuhI+h3OpIkHwV2XXTbR85SY2/+DIzbf9mmR1peo72APshbP06k7Y
	exNvAMOSNY4UL7QIuhvsuR2/9cSXseGhnmeDkQx1W9Ck8HAbxXCL10NcfaeePaBsHIrVQ72e8w8OS
	/5apDoVb59b4SqaVVFcxz+iFYnxP9w6p5WCasDpPSjOqpI056Et9+T4pKRgkbQpEJiZMBBZVx9VSi
	P2vz8slVOc4/kQ0VjQfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad70-00000006ptE-0n8B;
	Mon, 07 Dec 2026 18:06:54 +0000
Received: from mail-oi2-x07.google.com ([2607:f8b0:4864:32::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad6x-00000006pss-226c
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:06:52 +0000
Received: by mail-oi2-x07.google.com with SMTP id 5614622812f47-57ec8937737so1258333b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:06:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796666810; cv=none;
        d=google.com; s=arc-20260327;
        b=VHfVMwQBnsudlZvVMkPefSX10XubG0/4ONfqvnkfK6NSOCX6xTwkamREgurTh3G/F8
         K62+BZTV7LiD9tqoScUdOK72n5wAAnWi7AyOVcT+r9cHCmlgDE+Ol1roB6obz1M3Ibjn
         1BcsWCbb48Y6NE8B5ZDjQ+FMTZMY9NPiLdS7/mJoZCTVDf1xBAB5rU6f4YOYkpw0nGJe
         1gtcwGbvaIdRYWoiVIojmyJ87oNhUHDHiHpwoQ+tiIcY99onREfUZQbl3/ELi/I1YTC9
         wfiCg2z64TflankzAmkG2q/mvPAKe2cn7XRtM20lUgx3wdZtyAXf5+tHklQOOmAqyIV1
         noGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
        fh=cs4CLF65mb7Yhc0yXygbC1yOg4shGJONyclf3dislrk=;
        b=ZGzA4auU3YBD/2tCdC8cVvCyGOIV6x6eHOx3SZOG7ldSPGvHGbNtDqk928cEmudEy9
         FyLgqBVFGp60Es8frl4jGxT74lm9yulto3UJgwlr+f4lNWm6/yrbJzDpA7VD9fZIzKVa
         O6YCFQzVnxSeGapOSCZb8WY7K3tR8hAoUhxCj5IBZCpzMOdPWwGV7XSCkj4dOpM9T5MB
         VuDk01O4gIYUyDYqtHbiOmBTW2XwFrJDpvYhqPGNhJBTQMj7G+uC59SpKx4PAiP4znpC
         q112F6JA2IHf+AcgN3MjxwATUhPLPgCIDRafBXHuNR/BwxuYnKRulha0vHfTWrtrJ+fZ
         5D5w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666810; x=1797271610; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
        b=sgLexuFVDUfwuwiYIE4hOG+Dym1IjKP+3LME4kASj3H3IaJmTAE3a35Ic1S53bzE8x
         zXc1mCessmavSGj6skMT9C2utljTA2rq1jJfgCUMTe+AbRxJqt2WzNrx0/EYgtLv+Nb0
         6Y+l3tOpY6yHumCDBdTt8qtOhGWE0fnQQatUSYj3rVuER39jA2PpPj601iIL69XFLyis
         uxb+W3qi7ikaeryxuSJu7sxvjIDSYOZrLV6VaiH7NOCQXAfX6/AYRe25jzSvSf5z9SYM
         lbIQF3qDREswGH1zD2INxcWN+4X8jWByoQIBztmhqRzSuRbTmodHm9RJXEG+C68vdF9B
         3nZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666810; x=1797271610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=asraHBwCMEenSgCkq5iklwzPyt3do934lIF+6tIMuwM=;
        b=hjpgOtSLC7Q+F9UxCjmv38HL0Yg86lrq0MVRBcdFmgXI/Qlk42vEo5Pf7Gnt5BUxFi
         PhuML/nF+yo1Er2pjNH5HIcb/Od+Nqui/4AN+TdIGrxexEGCjO+FiOPiyBd9Wte0aXXh
         +UksL41ucnudm4QlrJr8bvdYY4w0Voo3R3GZe9r9hR+LR/KLNMJHZ8PlZglT6RVKQpKw
         NLVZUPAuErVK/hrJaqnLdwWve/eARXRqqRcZhIwN1b1gTZ7stIIgwP6mJ9aK62qajV0n
         I8PqG/hEhR9UkxDR/5do4uagmVK6qdggJfTNJraI0GKN4LtAPPv49WgYWfXU87DXv2Y8
         lT8A==
X-Forwarded-Encrypted: i=1; AL+hErHZKthNtnJiZXFOlyeCQGlYy0JSnzmE0rxFGqAtcPUWHyXlTyIrVnW8LYD/7ar4M6n6Deg/w46upz9gUcMCcL28@lists.infradead.org
X-Gm-Message-State: APuU4Z+Rz7Gaig2SesRNtWHPb3rbZ0BUureoaOBRkXUPwIUG2RXMrxiI
	MADyM1vAvpcK0lmpw5u0jTpl8YArxx6hdx6QKoq3yKey9tH5cuYR71G20ksZjabEK/z8PYNPVOR
	1xageu7OouHZdQX1CWrVpzEPX1iXKSmc=
X-Gm-Gg: AZFdTZeQCnneNLKRkhg3S6AU9n7T51J+ma+Ev37b7qyNxg/0OiQC2b5daG85btk3pLZ
	84bypWHrYpT53nvahjnPVmle3SPKtv0XSX09/iLHxYBEBUFDUgmI5D8lgb/23CVuwH7pBuK0a0Y
	kPl348M5nuUzYS5GmIIbahdmKeN/wv8slmKV1V8DShMeOuLy9H2YmkzJPOgCQP3EtqDK9qldpWf
	DkH7eHZ/hxo3GaimN3S7RHZP1WB+7RgyQyFNbLx1vWCOZ8plpJRlwSASevyuHtoNkESz7py3NYo
	W0hVEIpwr6Koj3IaNm5PECO3trb7re92ygTFzGrPEZiwsFJJM+5bHuQnXTSKEU5s6D+Mc6TJTAM
	NqCPhYcyIudP8KNWulo1v+4l7JVXS0iGpu5gs
X-Received: by 2002:a05:6808:2396:b0:4b9:e88f:89dd with SMTP id
 5614622812f47-57f207d6c9bmr9665499b6e.43.1796666810170; Mon, 07 Dec 2026
 10:06:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
 <2026120724-appliance-resident-91e6@gregkh> <20261207135109.fd2E52qu@linutronix.de>
In-Reply-To: <20261207135109.fd2E52qu@linutronix.de>
From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Date: Mon, 7 Dec 2026 13:06:39 -0500
X-Gm-Features: Aa3M54pXUuMvbw9QbyvmPEeyi8FUdozKnOeteY0y4ntHjP5VTRaokxsRInbAQGA
Message-ID: <CAFGKm+wSt--xmGSVKTOq1WrRCmMLXXF9VASc8yxxS9gAn1X37A@mail.gmail.com>
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Greg KH <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, nkapron@google.com, daniel@zonque.org, 
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr, clrkwllms@kernel.org, 
	rostedt@goodmis.org, linux-arm-kernel@lists.infradead.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100651_528334_089EF87E 
X-CRM114-Status: GOOD (  18.23  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg and Sebastian,

Thanks for the review.

1. I found this locking issue on specifically PREEMPT_RT while
manually inspecting drivers for locking patterns similar to those
mainlined fixed by commits 8d63c83d8eb9 ("USB: gadget: dummy-hcd: Fix
locking bug in RT-enabled kernels") and 09bf21bf5249 ("usbip: Fix
locking bug in RT-enabled kernels"). The existing local_irq_save() and
local_irq_restore() around the completion callback in pxa27x_udc
caught my attention because of the similar context.

2. Regarding __must_hold(), I can add it to req_done(). Since
ep_end_in_req() and ep_end_out_req() now have the same locking
requirement, I think both should be annotated as well. Does that sound
reasonable?

3. The original req_done() already drops and reacquires ep->lock
around the giveback. As Sebastian pointed out, this is necessary
because the completion callback may queue another request on the same
endpoint.

4. The change is to use spin_unlock()/spin_lock() without explicitly
manipulating the IRQ state. This keeps interrupts disabled during the
callback on non-RT kernels, while avoiding explicit IRQ disabling on
PREEMPT_RT, where spinlock_t is implemented as a sleeping lock. This
follows the same approach as the two commits mentioned above.

5. Regarding the patch
https://lore.kernel.org/r/20261204185128.1688263-1-praneethb2002@gmail.com,
it would conflict with my current version patch, since
ep0_end_in_req() and ep0_end_out_req() now acquire ep->lock
internally. I prefer to preserve the existing locking scope for EP0
operations. However, if you prefer its approach, I can adapt my patch
accordingly and adjust the locking of the EP0 completion helpers.

What do you think?

Thanks,
Xinsheng


On Mon, Dec 7, 2026 at 8:51=E2=80=AFAM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-07 21:22:04 [+0900], Greg KH wrote:
> > > Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queue=
ing")
> > > Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
> >
> > What about this patch:
> >       https://lore.kernel.org/r/20261204185128.1688263-1-praneethb2002@=
gmail.com
> >
> > ?
>
> So it seems that the error case pxa_ep_queue() removes the request
> without any locking. I would suggest to add this _here_ since we get rid
> of that local_irq_save().
>
> Sebastian

