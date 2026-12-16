Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9E0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KgO+v/Pu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB5zqFZl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=; b=KgO+v/Puy5CODs
	rT+0hphJxj5rxr2JHdEQlof+dfaN8Yo5JtkBEU6Rc7LPSS4DO1AN0LjpY/XEFa6suEx4VcqyfEm4i
	5YWvM3CIvvkkSCzXNwh63Q9PLj22KEaG4hAccq/4msLQAwKt/wm8J5rMBFrELS9zY3Z2fQ0cF+TTk
	TAVMe5pFNXejCq5gCKrocd3KRS+mQuvKZGJJMeBcTGTzjgMwFMdBC+om2odXiOxMBbu5k593YNC/t
	TecQh1/oDt4k6MMoOeXfOC6nlwfjV63pOujASg8gU/CdQBIALVM+S4t9C+cGG+sHaP/DgLrtBWIyj
	KSrLesbCVaFGXCcQYKkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtQz-0000000EiQO-0bAd;
	Wed, 16 Dec 2026 18:09:01 +0000
Received: from mail-vk1-xa2e.google.com ([2607:f8b0:4864:20::a2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtQv-0000000EiPK-3r3N
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:08:59 +0000
Received: by mail-vk1-xa2e.google.com with SMTP id 71dfb90a1353d-5f0389a4086so1217926e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:08:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444536; cv=none;
        d=google.com; s=arc-20260327;
        b=syfWcTKmPEpZzLr8awTvsmOC0Znx5YeURfIbTInRe+Bf/h+QK48IdUyZeY/tm6iRMV
         52kPqKNeLorFaWg9V9K7JDLend1Lr8ZIhWpfaaqPPbgRe2SQypWuW7ATTSDKZMrVA4Ho
         A849erwtQTPEKcyZMerRRIDA9GRknHRAmr6CJjSb9031X+uLkKbfoTs0o6ZJrTHKCLAa
         arMrrs5zYgIaKwZeR7M1HPw0Fa+W1IdxL8b0cIRdct/Reg08Cqpk6sb3ErjdmSv95W61
         0E4tM30eAbN3WGPmJhevVoAX2WPRaVeEXhpk4XmscMCENWlKkjAu2w8dwEEY78/ygHKR
         KkCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        fh=06xMvW69Vr8fp/vwH0cE2pZL1VS/4uccvs4sy/pSqiY=;
        b=h5j94XmjAzfgtlh2kv+UfM4EspNxhCG/AB5I6xhMlOoBqG2kxrguUPo3aQ/nPK5TBD
         GocKsRQpjDYMBLPEcF88GoDrag+ZKbNwZd/sUCHv7qhu+Fia/987LPnI9E/aCXy+XLFa
         oVlrtsCAuf65V1HePpB+AGl7wl6ECeUr1Iv6a3VgTE26OFwe6VNzfGTmqZFJ6emBzOyK
         sDtvzxF+Dja2rYRrrCpidt2npjVmKVKAOgI4iKwno1ZuwUGs0dAm1xaIIgutBbX9pnhe
         RjQ5pDvf2ENRnIsut4qdUDm9W5vZuXy+XUr1DuVXMXd9NoAfV6fJp7txXkFnBXmTxZSB
         gHeA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444536; x=1798049336; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        b=dB5zqFZlcqFfkJrHIWtrMlwZz/KMB2ki6YBxf6aUPe+Wc9g52MNdwzyJF+7LE14Cab
         wcJ+O67XrWzC0XlBRABkytb6sXCWDtEsHQBZf/pUwkgZTHMLX5//Mu1cVfgV05BczCeJ
         jpu+9GYK2qOYGiDtPLapyMDF1W0VwFypTmRXr6DrPigqjS4+klqNw3xVvQYoThvcu6Y+
         plJpLmALR5VAQpah2c7HPJ7eSMFMP/QoQeDuJxmsoU0Hyjpy8pQwjrIurGKo27a6S7A1
         OZBZ3sGXuaLlWkSqTfkK2d/OchT6t70bhfb+WDZpZzzdSxM/juCPaxhkqQDsE2MA26Ao
         XWQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444536; x=1798049336;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        b=1aIXh00qxTpm6ltKyahRB/KusVwap+7Q9jIxtpuiql4gsvX4wq7xv/SYLlWMB4IhhA
         SRFowoRej13SHaJ4GXagVKY72Ess2prBBO1OJNArNBp9gOWWRgYuqjJT9dEr5FpC1eWG
         tTSASjo0peCB/fvl7ey3cSq6q01N/dt9QvrSynrtrYjho1foY1x/gjP0Ed1n76D5t1cI
         fAPZAsYswhp+wQuyBvP495IeJTmVcW4Q+y3UhInCEvWN5sGXJiWi3rUwlS/asnSEW7P5
         mAluCzlUoGpPUll1fOxTWHmy0GHyY2DPYtOjHVId+twMF7TyTQ4stkew4hs9fnvpVb3f
         9B8w==
X-Forwarded-Encrypted: i=1; AL+hErFm3EjHJfGFMiW3JJaQLOBXchZa9ANR/E6oJOcOYisHEWfZRtcB79LFNPNwLSJkdRbXLOTlCI/j5INrncy6cvbS@lists.infradead.org
X-Gm-Message-State: AB4q+uEnT3t6w6OdWnJPFiGqpwMa13qtTmY8F3z/eHyFyzjkhcAxxJ6J
	1BsKrv7bNvjca7VF7NlQOPEKYhB2A+YRsemBlnh1BiZGmKtnGpSL9nZfykO7JHnCnxPd56GCUVy
	h2krwBTNOFmx9YmR9l8po3lXPwsKCgJ8=
X-Gm-Gg: AZFdTZfe5Z//Y7Eaqd+B3AJ7Y0fhALi/e34YdDpgx3xqbd8Wfp44h2rpYa5+q6Ldr8/
	vSFAkWICw3A4N+OUWSMWCYUKSj/ggbzmEIXJhUQPin9svjLMhwMZabUhhWccvZwPH+PkVV+tlXD
	kJNP3/y/KaXYwW2SVN7QiAUI8+CmMdm+pwXFN3EiZTbek15Q4THmUSMt7boWOoEr/DeodcWx3Vh
	Cd9B3YnTEA/hXX2IIKETQ7IbxYPkVFpnGFOc32Wnb5/7X/WzbV7K50PZyzU+jaB84Rfb9E6Xm2g
	G8I0uaInSsDCOABgRfoQBACKANRP6ktsr/BMuvrpnJ9hxTUWMqfhUphP5nGRDGRpYzHWZbu2djS
	of5nTze0/HKBHZkw9tWWIgXeG0coo5mCFHu1Vv8P+J+cQexnRyk/txG5MND5UrB/Nqy6D/t0RUg
	kmCoSCW2hTJjBgkoAUVbKsa980MWG4zW1OS7eYUwEJ5v4qTzDQy1ngeUZC6asuKWWei7Gi2BuPO
	Iuc/ZMRxSSRt4z5TUKnG0KqtG5K1p1lrwRL0y9GssxwMFn8xjecoqDXDDeGOKjRUehuDevBTXg=
X-Received: by 2002:a05:6122:ec2:b0:5ea:d03c:f0cb with SMTP id
 71dfb90a1353d-5f1ab2f771dmr2393273e0c.0.1797444536185; Wed, 16 Dec 2026
 10:08:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com> <ayJPtwzHK0gRStfQ@ashevche-desk.local>
In-Reply-To: <ayJPtwzHK0gRStfQ@ashevche-desk.local>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 11:08:44 -0700
X-Gm-Features: Aa3M54pWphfkZt5vxP350BBnNE0_cgoucvG488XD5WIxwn3TtEzCb9iECh9RhJw
Message-ID: <CADvTj4qfrLuBYfNFr5TLMKk9WQYuywJZuniFjCEcSA0xTOPMtA@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_100857_966679_35BF4211 
X-CRM114-Status: GOOD (  21.09  )
X-Spam-Score: -1.9 (-)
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

On Wed, Dec 16, 2026 at 1:45=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> > This series combines eight previously posted 8250 submissions and
> > applies directly to tty-next.
> >
> > Patches 1-5 prevent a reused port from calling the previous driver's
> > divisor or RX trigger handlers and fix baud rate changes on busy
> > DesignWare UARTs.
> >
> > Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> > account for dropped input and fall back to PIO if DMA setup fails.
> >
> > Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> > current DMA block, including when the transmit buffer wraps.
> >
> > Patch 11 accounts for completed transfers and stops DMA callbacks
> > from restarting a closing port. Patch 12 lets serial core shut down
> > OMAP ports on removal so shutdown cannot race the first open.
> >
> > Patches 13-15 keep software RS-485 direction changes in sync with
> > the transmitter across timer expiry, DMA flushes and live changes
> > to the port configuration.
> >
> > Patch 16 blocks late TX starts during shutdown, honors the RS-485
> > post-send delay and releases the transmit runtime PM reference.
>
> It's already like 20 versions of this series and still counting...

This particular combined series has only had 2 revisions. I think you
might be thinking of a different series of mine that was also 8250
related.

> You need to do something on your side to make sure one of them is
> kinda stable. Before doing that there is no sense even look into
> them.

Yeah, I was trying to do that...but then I was asked to combine them[0]
which kind of broke Sashiko's pre-existing condition analysis. These
original isolated patches were fairly stable before they were combined.

[0] https://lore.kernel.org/all/2026121411-guru-parted-a57f@gregkh/

>
> FWIW, last 5+ version of the series I just dropped from my mailbox
> without even looking into them (and yes, I was right to expect more
> to come).
>
> --
> With Best Regards,
> Andy Shevchenko
>
>

