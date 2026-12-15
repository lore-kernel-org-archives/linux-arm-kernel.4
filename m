Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCE3606A681
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v84h+fe0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=67ffmkad0KaJQQuUMR1TXz1WYtZ8lj3Qg3hY0SI9zGA=; b=v84h+fe0/xerKMUoXxj7+jV83C
	Aiz+e7AmTOMvNkw9j7aD1N7LJXS7NzfvLSocrYg6qCswXXC+N46FTpTJEvJHXyfvQD/U/N+YzvEmy
	yMhiiBZwFw0hQN0SVciiZ4L3ki4IKWmm/IHs+qPOvp1bk9NZHxyCzVytZZiKLTlrQyKtnAJbR6LKa
	K5Le5o4KMPLtOQmtWdmdGNujNmE8PiFapPy3RFvV1uKiEkK4TtktzqS5eWFKWjLFW1ruZI8dJJ2J/
	WTBNToKfpJxNKom/dh1X+aqLDT3ww4EqBEdwH0lRW9ifevO8Tea1e3B6eDTjH9kJJom7vh8gKnv9u
	XJkCiSug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSea-0000000Ag67-1bqH;
	Tue, 15 Dec 2026 13:33:16 +0000
Received: from mail-ua1-f44.google.com ([209.85.222.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSeX-0000000Ag5a-0smf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:33:14 +0000
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9906034086cso167410241.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:33:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341591; x=1797946391;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=67ffmkad0KaJQQuUMR1TXz1WYtZ8lj3Qg3hY0SI9zGA=;
        b=TyE7FXck4cCdxOpg67tlJWmLn1V/LcVfW213fXcruwu9lD5tEiUoa+KUrbRnkIGmf5
         +Zwm7V/DSHaNRwP9vEXyFXSm/eG/ZERdmoiSK5rrAVUnK30i7UfBuc1FKigUYLoKaTOi
         gokJt2VQKjo+HdRhNNrsZY4zKfk88gexB53qhp1T0ZkhtuKmW/BvhFjom4uG+0fmNdiv
         pgOvHOHSs1xM26hWQQa5rrhm3z6R5y0D0ScYwdA+uph1SRT/xCRBPCEV4KcCNHXFeXWY
         Y+CTk2DLyH089fCK/ixXuUw4Tnj99V6o4j0+JNQw4lhF9fkLZ+bSEVGaaUvBvE+KPgD+
         j5Wg==
X-Forwarded-Encrypted: i=1; AL+hErG3qUPo71B8AB7yl1Hh37xj5ZtemXxnOiLxUzTdC5U8lpZYLo+uNsleZladV9yt7DKGra/vAaF98QHza71TqqTH@lists.infradead.org
X-Gm-Message-State: AB4q+uEkQ2hc7pH8iaTo3VHpqlVcOk6eUerX8kkpprpYIcc+f6+rws5G
	yuA9lm7ycbRGA8Sj0dxcHLa3nwBurKMdnta1d82QE/L/FElcD8I2KFFsna8AI80B
X-Gm-Gg: AZFdTZfsbifDGG6vvKgAUEiYDqPPnIAbxJGwFFR4UkAAtdPvpXNBNQYts6agfGKTSnS
	M0B5OgfxlJofHfTHvwVml8pju8VGpkHlBLW0N2sw/ZqVmRtqfTWRfBzSag0N+V5CSbbJgf4FJ3X
	JEhdS1X8OOKjKEcOyOf4i5DQYIsD/VhGvSn4y2hxLxk2cGQ15ZLDcrNWenynqDehkK7nhyTtvRB
	nVz12TGyUyrKWsOMUBSC41BWdvqPfEHs73K4E3Du+Skwah2nqvh9aK4nGHlr88inHRSx1NzU/T9
	myxE/7fg5k2/jBwF/FcCHbTxQPliroSo5gFau6f3Zgm6dBT4dLzg/bf8MLphR7xqGe5nAUOAmhq
	VKSEt40+ogyGeOqgQoVLcBKnZsWAyblb/vm5Q7/ccT0u0DmqVi544jnTzAs9V/j9uNX9EaS71M3
	T/h4W/YuQCc6QbVoKxneCwUBEUba4IvU7t3v7fO/UrRUWZlXGSImES2ASZ0Gk57rmzzdGAr8ToQ
	3sfxMiGfXZYVyRV1kPb+Ivtz6g/pWBjpGMUFLLL/uGUL7es3/Jwtmpgc6rGWQq3u9EXrUus992b
	Qm1uko7mlp/JRXVw+CDjv1TJdNGfGAc7y+pB1OFzMMWQWwsMWlFcbDxTVNBbZSrVbTErXL42NJy
	1nV3hPo12pT/v
X-Received: by 2002:a05:6122:20a6:b0:5f0:4b0b:d822 with SMTP id 71dfb90a1353d-5f180213bfamr4244838e0c.4.1797341591527;
        Tue, 15 Dec 2026 05:33:11 -0800 (PST)
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com. [209.85.217.49])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1ae88dcsm457196e0c.5.2026.12.15.05.33.10
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:33:11 -0800 (PST)
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so193429137.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:33:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGh1624LIgdDrN3AVqvUoqOY9G0jpT+7JorA6VxVsfqaI6H0+FJgGkZkxiom5szZ3SGOgg0zDoLxGtmBK3pc24j@lists.infradead.org
X-Received: by 2002:a05:6102:3746:b0:7db:75dc:714c with SMTP id
 ada2fe7eead31-7db8e1c3c59mr3883705137.23.1797341590687; Tue, 15 Dec 2026
 05:33:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129193702.3730319-1-cristian.marussi@arm.com>
In-Reply-To: <20261129193702.3730319-1-cristian.marussi@arm.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 15 Dec 2026 14:32:59 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXhDwE+SA6g5PLpb_CJT=g_0vLPiYGES0TZcMGTqnCkeQ@mail.gmail.com>
X-Gm-Features: Aa3M54pAjlbmXppDry-2_SKWfMHg48czYlQUjlGFxsywedBPinR-NcD4VQyF-C0
Message-ID: <CAMuHMdXhDwE+SA6g5PLpb_CJT=g_0vLPiYGES0TZcMGTqnCkeQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES
 with missing latency
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	arm-scmi@vger.kernel.org, sudeep.holla@kernel.org, philip.radford@arm.com, 
	tanure@linux.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_053313_281259_E9234C16 
X-CRM114-Status: GOOD (  22.43  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

On Sun, 29 Nov 2026 at 20:38, Cristian Marussi <cristian.marussi@arm.com> wrote:
> Allow for out-of-spec CLOCK_ATTRIBUTES replies with missing latency field.
>
> Reported-by: Lucas Tanure <tanure@linux.com>
> Closes: https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/
> Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>

Thanks for your patch, which is now commit 37032253839ac81f ("firmware:
arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency")
in scmi/for-linux-next.

> --- a/drivers/firmware/arm/scmi/quirks.c
> +++ b/drivers/firmware/arm/scmi/quirks.c
> @@ -172,6 +172,7 @@ struct scmi_quirk {
>  /* Global Quirks Definitions */
>  DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
>  DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
> +DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
>
>  /*
>   * Quirks Pointers Array
> @@ -182,6 +183,7 @@ DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
>  static struct scmi_quirk *scmi_quirks_table[] = {
>         __DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
>         __DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
> +       __DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
>         NULL
>  };
>
> diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
> index d8ba60b95652..11b57ffb2d4d 100644
> --- a/drivers/firmware/arm/scmi/quirks.h
> +++ b/drivers/firmware/arm/scmi/quirks.h
> @@ -48,5 +48,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
>  /* Quirk delarations */
>  DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
>  DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
> +DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
>
>  #endif /* _SCMI_QUIRKS_H */

Is there any sorting policy w.r.t. adding new entries?
E.g. imposing alphabetical sort order can avoid the typical conflicts
arising from always appending at the end.

Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds

