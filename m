Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C442606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VMcvPDmw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJ4wM411
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=; b=VMcvPDmwI+4zCQ
	gOCFgbHBVV1gqwSuOyZuUwZSTWopiwgLpol4KyS8c8WLm3GJXXlaodHYByxurlE3Nw2JuFNvdX0kd
	OgmGpX0CaGhAWhK/X2CFxPWQJGeWAzB5/4osx2Uq82sP/yt510nmorNsJgMQlMl8SXb2BIQN5O+Jj
	d4+Kweh/emQ+qu8/6HWkj+MdU2Q99wQz5xLrCRdH59wGHEibmCIX12ewAM38Bv33IApg2EgwuXoL3
	FfAxqeBPeEeSDqyIeK+jracUN6XuNgjOt5lC/x8DexuF/Mqa6Z9g2wMJeIrMXb75cAlzvDM8RxJH/
	OTbOLrYB3hVPBQeMb4Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYi7-00000005nYm-2n39;
	Mon, 07 Dec 2026 13:24:55 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYi5-00000005nXj-2UDP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:24:54 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1880373a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 05:24:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649892; cv=none;
        d=google.com; s=arc-20260327;
        b=i12mKM4C+5f0sBE5siFaY7/LwZNdfzAtBU89dRfQM9DMiG/YKMbvb/L5PPm4/kyXqD
         7q2VrgW8mojBUkGFHh0YF0HGCN3u53OgOG/s7Rh2WmlBk1tuyvAbPCcrxnRy8SNQcT8s
         ahgdBp5sXdaPVH4ZTTtTt8EXK+zvIKMxcNioL6rZEqyPWDO3TfruTS04/S3UqHO+0j0v
         NtvjtuvaF8LP1Y3SYv1yvMAa8/7KI82edu3XtAsOw4wdkS4IiCSgbpqy/hIOBOnCY9IF
         fmI9glG8ERA312jI63U/7BYBvWc0eZvAqsAYA0t8/0s/ygj54LYVuWV9cw2phGAFHWhW
         V6lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
        fh=oKB+xenSHxeSeXNA/5vSPr+vqLLK1mOVadTz7weoudI=;
        b=gIh4YXO1cDMj/KSVcoNbtxJeQdtpni0aL7mxVIoaL9MYffOxR////hZeEodGmc1UVm
         grTnQNQAAmEQb5e0zEbUUJW0MJVu5DuuyKIhcaRMYJw0rRsl+Alg1pHFCma/W5J83VZV
         i6avR/og7U1rqjc8NG/oeMDJ/FjE8sm+WywBGVCx0bMOAjOro5cnIbgJJKwDkcEuppTu
         mfUiAuWe9VMkbkoLoHeAh/GdOVOeG2DDAMB8JvBia7PMm3AET7zWG4jRnl0WBb/Vo6aE
         hLiUsabdHk3Zrw2VH+YaJ52aBbTDvZULrn/iDOr00SBmkcCuLlA/QsHpJukAqrdMO3mo
         IXEQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649892; x=1797254692; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
        b=XJ4wM411J1ij8Y5U0IkNThJHet1GKauIRiVfLabWEvTUUQLupXh/kf/grxQfUeQ6Of
         h3ekDCfl633N1G90S58Nryt5kRpfFZtLtaH/qKktfIzxTemXf8MnCZWe8vQB5ngsw67H
         9kNYT7Qu0jqX//o5mTevV7XaUE6bHL6Rg04EZsL07ShntUO+SpicYel63/MR/ddRn3qV
         GSA70V5cWEiHF22huL33S2waFA6LX9uvZkxMtfkUMswS0zV3+rw27JHDiHOxczOUfCKD
         idYpJ+CIhxt8BH55r7dt+1nqYQy4Qkh8maeaVzz431AgPUYPhyEsu2c0419Aa7/ODagT
         Tvcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649892; x=1797254692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m83HXA7K4QUHXu7mTEFLvYqpZfEvnd4MqjF+lFGf8d4=;
        b=P1DDsIvs6zGerlrbcAna1D1SZx8cQ/mJWTNG3S8kDZVGb3mDwJMY5NNzb6P8ymUY5J
         zZrghfIbb+mEqSBxmUhjtmp8+hMsroABaqYu3B3/WqvZus1W/2agIVkElmB7gF/8/EO5
         HFsvQH+XL0eUb8pAdyBGBgIaI/0l+Eptzhee1NT5yieZ6rsi687hpsQZ3+I4Orvu+7Ga
         p/9MhD5E+Qb/Cv5AxNDanvVuZ+IDzxtH6TBMfAQolHdOUNvHJZ0XyLM5uOroQylHtJGB
         LrdmNgvr47pnI7AFmSIg5aq/9L+TxMz/W02ra6O2p+n32ZNX8T22NBVblf7YfqGdfpRQ
         AipQ==
X-Forwarded-Encrypted: i=1; AL+hErGQJiXh5hioI3mFH7TeLaXa+ZSOmAUL3ug1CXJ7aWIaFk7OY4LZaj1meTrYcRr/ssy2xw8CDmZBOQcvEfTkPU0G@lists.infradead.org
X-Gm-Message-State: AB4q+uHuuG2u/bsYWmGYHvz8W4DT+9RDvoM7Ud6i61XqZBwpGeON2/J5
	H+gFF6Cnfh0G18/5GdRRQky4CTo+//I3Fb8bpXTdcnvXORJE/uq6NvU3DzQ9maATI3ulziE7TVZ
	JymcjbCMaWmw5b4+/EYyuPKwHxVw5iao=
X-Gm-Gg: AZFdTZfETJstES6EyMb/5psqUB2tBP2Ccwe4N0J9t8VfzKJtzyZQcsIB/8rT4QTclfZ
	Po7xYIk4+xqlJb0fc/55MXBy92IqE2zHdfF4qButRtBewMrGBhAeKrBZ0puId1M9G0F+9PbiCxQ
	xPrSMS2e8PC5ZbGmoMNKg8lUwxoK1ZvN6BqOk4SZryK76GN9iQnbPbqQYQwXMzjEIMXNiERXd1k
	YhMFyq/sYZnyb5vPdd68f3LmIHFS9KlS+gFUgJ+M5IzudgBhUuHA+vHb+NoCGul7OWg/5vYiY2l
	2pheTyqT+CGKHXelOLcRENFz6Vbq0azTSYp58ntPYJ+OWrjjer5/Apb2P2ffN2CiDmA9YnQ3iGz
	Bm2wNIAxqihzd/mCPhBDMxKUkDLc/+qOEhnQUe5deFIXxFXt5o7Qx8uVEJFIKE/rdxMiET7iikb
	HXUJd7Il7bloc2
X-Received: by 2002:a17:90a:fc46:b0:3b5:4ce7:33de with SMTP id
 98e67ed59e1d1-3b5e06a6562mr8938959a91.64.1796649891879; Mon, 07 Dec 2026
 05:24:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com> <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
In-Reply-To: <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 7 Dec 2026 13:23:43 +0000
X-Gm-Features: Aa3M54oKFdTCQMExO7xMg1GVR3F5vLyBd9fs6hf6C_OrSji4U9Xp5hGQHFUnTBU
Message-ID: <CAAxh=juJdDXqv+Ta5yWTEyoZOsu23RPQm-zVSZn8NHEE2rUfBA@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Alistair Francis <alistair@alistair23.me>, Andreas Kemnade <andreas@kemnade.info>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_052453_637921_1A4F5A18 
X-CRM114-Status: GOOD (  12.56  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 12:15:54PM +0000, Mark Brown wrote:
> defconfig updates generally go through the SoC tree.

Ok, I'll resend 2/2 for the i.MX tree after 7.5-rc1. Could you take
1/2?

Thanks,
Pablo

On Mon, Dec 7, 2026 at 12:15=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:
>
> On Sat, Dec 05, 2026 at 01:47:12AM +0000, Pablo Mazzini wrote:
> > On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> > > The SY7636A is no longer bound through an MFD.
>
> > Could you ack this, so Mark can take both patches? 1/2 is acked by
> > Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.
>
> defconfig updates generally go through the SoC tree.

