Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00EE606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1btQ0JRY;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gB+DIamx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=; b=1btQ0JRYFShsGTgwJDlBfEQ6BE
	fMjv6mrCqj1xmSw8/4cGqXHkkR6LmgemBhenmI2jK2RKWgJ/Lh+qUEM2qw4i4GQepIfhlDKxp+1az
	EmPJaQpGZys8NJ81QSYvwVYxL1WJcXeRSE6x6X1OFqC74M48gQK6w7S8iogPLFugrNhggmNT9PG0L
	M0RwZYApzbwiNCqyvjvfz+Lm+ErjuVwlsL0mtzGOe4X1ZMsvPBQJyMOc/k0Le6I/mmuRwJsXu6PKG
	Cfzvj64wP+Igjd8lWDdrIWH/j3aGahv1lSouQiBaqcpWT86f8FXZENqPE3m7rNF1WZyLJBe8AT7zU
	+3mDXlFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG1e-000000003Pn-0C5P;
	Thu, 17 Dec 2026 18:16:22 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG1a-000000003O4-37j3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:16:20 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ec72108a00so592939f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797531377; x=1798136177; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
        b=gB+DIamxaRDWhj/LSWSgKvatrT6bGSJhm7B1lkNeSchy0u6zPfsW+XDytcM0Igq+M4
         snSNdeyH7z8ZPPAAnY9bP3ypNNU21DsIrhOmTfD4Uwd/DK0xle38OmbS4hNy1euoUN9c
         +bpmHD9LySqcqthNR2Odv7UEM4BnepW/OMXT9QdE8i+UKxp4vIyWRQsChMqGpySi7E/a
         g2yrGgLYvsjfQKbGBqLmPEJsWKDtCUrffB4/bEztyvFPeegBuAJXVFel+RxXvVe8fJEJ
         Bu9UqFs93ptaLdSHf5676G9ItVfnZ00vHdkq283jlofo6bgZ7b66twEKM8cQ9qz0UU8j
         WI4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531377; x=1798136177;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
        b=O4f5P5yj6iWactKEfjJ1pPUMT+W6ZVoQFKxgueGMOjQ9baoFCY7rUBjn3dHS6wqmUe
         JTk36XJ0N/EcTKigKuYP+Oh6d5dXODLBR2i3zwzj4hD8YXmPXsol+TZ6gJtYmKHmGVTL
         IHRXi/heiBmzQbG9KwqLP16inA1x2RB0rwQ5ncWlFQVrGby9SI3EdIMwyjpJfZ/Le3Od
         fKm99y9dwgWcLqMbI/GVf4O/ssPAhuAx0a90FkLFmKmsAS14aVQdytCcbJMNVd6iaHJe
         MHDQLhne2fPHgo7BkQpUh6rXqU3iun8rHyBukFTw7848rNpEtXykKkJC0WUqHe3h8u2k
         8t9Q==
X-Forwarded-Encrypted: i=1; AL+hErFM7SBDtmZOsJB1OWY0SlTkTQNUdDV5vdiGEyvox6gET0vlBn9niR8DW46m0cr3xO0RXesAPI5o6wIc6DFeemHc@lists.infradead.org
X-Gm-Message-State: AB4q+uEZQd5Zx155/5YsSQbaGKSuzgPJMdZTYhiiXbNPnop62ykSsCpQ
	SeivyObaseXGvr/xZCm0EeD67L1SAbDb6Nnmia+Ac8HmMTF5GFUZUa2nWo9sSN14wCk=
X-Gm-Gg: AZFdTZdIDwyUfucdLErAFzvV3lyODQSLcGDQ8+qYWyJIAjzLa3u4zsdPsWJy68+J7LF
	ChcbXvrU4nqX+IJJ6laurUvq1M1I0dAG7tQzxAVnokvTM4FZx76k2WL46cjOsexnTdMJIcCRFZ1
	GGjCdvWYG5Rv0onAsnczZ0a1cIEJPqzSy+XRCKZNjZei8KxyXa3VjrxpbHjQcXMeEL2p9j3OXYE
	8k5YVzVvCTAn8Sye0OCeuqjYZOi3GrePHrY/qp2H6FqS9aIQM/YbJutKCResDaWEQABOniElVM7
	7Zwevc1WSstv9m2LQMXxtypLbAOvFMR/Vk5x7u6XfdZyIcuJ2a84wdHL8Vsm04YjUMz+8oY7wf1
	ckrfk9g1NnKpsTQ0pffmiha4VrhZwHdD5+qDuVAYZ8Frj+SoxlYSuciWWCMfB7sDjJdVwNZpRGB
	gQmmdSD3vOHvSn3UoSus07ttgTB1ftKVQtPLPlQOX8T0fiJ6oHkGJrMmTMNf5LXyyWwyFwKtMVV
	J1kLTx6bori5v1itc6mXO5cuBa683P1LaR1ocucNHesRPnAoUXhoSDUnsggQ33GUhXyNNBozkhX
	iuMfoOAnLfER5vuZx4nXWXR6bN+ehaSTE8XfabfAF1X1SzHArOKzW1o=
X-Received: by 2002:a05:6000:2012:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ec1a883bc5mr4921030f8f.1.1797531376644;
        Thu, 17 Dec 2026 10:16:16 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm14128589f8f.41.2026.12.17.10.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:16:16 -0800 (PST)
Message-ID: <5aa613dc64c9086d37faef1380fd03c321a2ba9e.camel@linaro.org>
Subject: Re: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending
 bits
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 18:16:55 +0000
In-Reply-To: <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
	 <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_101619_568276_BAF20D1C 
X-CRM114-Status: GOOD (  12.34  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tudor,

Thanks for the review!

On Wed, 2026-12-16 at 13:43 +0200, Tudor Ambarus wrote:
> > -static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
> > +static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>
> nit: now that it returns the bits, acpm_tmu_get_and_clear_pending_irq()
> would say so

Good point, I've renamed it to acpm_tmu_get_and_clear_pending_irq() for v5.

> >      ret =3D ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
> >                  sensor->group->id);
> > @@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acp=
m_tmu_sensor *sensor)
> >          dev_err_ratelimited(priv->dev,
> >                      "Sensor %u: failed to clear IRQ (%d)\n",
> >                      sensor->group->id, ret);
> > -        return false;
> > +        return 0;
>
> nit: if the clear fails, the bits are still pending, but returning 0
> makes the handler return IRQ_NONE. The level IRQ refires and retries,
> which is fine for a one-off failure, but repeated failures get the
> line disabled as spurious.

Right =E2=80=94 that preserves the existing `return false` behaviour, and f=
or a
level-triggered interrupt (IRQ_TYPE_LEVEL_HIGH) I think it is what we
want here: a transient clear failure refires and recovers, whereas if
ACPM permanently fails to clear the interrupt, returning IRQ_HANDLED
would defeat the spurious-IRQ detector and leave the threaded handler
spinning forever.

> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Collected for v5, thank you!

Cheers,
Andre'

