Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6320D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wCGJAYib;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hq+9YI2o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=; b=wCGJAYibFqlMRD
	gzFCxLEPyzS/7FutM9g9WeoZcXsGoVvylGaQminncs1tDUoesbrgI3uK0SCOquSNi99r4EhcLOUPr
	XPe91cm40/l3d5SXX3orPoKrjNCtOPBSRxhx9XoREJ5wnsY7CFjxZHhPtr98eFh2vxn3brR71eb9O
	siyzrUda2/pwBvY+vCLoXw0c1DhlYkcu5pvna+QRpZ+T4fIiA8cfilSoebIW/MMCCAmXmBxlT3aEV
	SySEgbeAcI/y9gOJ70BYcdoSdmGESrmveZzrPaBDD1yWNskIvYVzTbF4rL44Q6XrYdybhoSS/8ST0
	T+4TMwgJZP8vu9IzSu5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiaj-0000000BKQg-1y9h;
	Wed, 02 Dec 2026 11:33:41 +0000
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiah-0000000BKPs-0Cu7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:33:40 +0000
Received: by mail-qv1-xf33.google.com with SMTP id 6a1803df08f44-9211bbce3abso99496646d6.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:33:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211217; cv=none;
        d=google.com; s=arc-20260327;
        b=crmZG0ojqLf4DhabazK77BgazK0+wybfDZF2IEqio0a5T7RHnRgb+aRmPvieLxvYWo
         US+v5YhIG42YUpZ+6Jifc98IoqE1PHYEzKP0MhqwEePsd5ajKlSNPdIExS+TFqGKESlD
         Pmz2qeK53NGjv5IqTRbk2DyIo8aVlZZd4xhrxKSdThY14XRnYthzjMxfuwu76GYhhxFW
         ZnVu4PHlEFFzM/ngg3TE9noDXoIDVkYUWWjI3Z+xU7E3rCWoWj4Po3IWErjuJyD415wq
         Wl0QqFdhd/nmUmzIsXejuKrLBUhgX/tZ4cprFmp27sLa/C9/n2mLX6IRjqZsyFd9Y2Jm
         kdYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        fh=1Hd+En9Tjn56N649CHbCP3ZUo3D1Mho7ZoFbgtd3/yQ=;
        b=qEAB9TFqRt/TU3cEnCKyB2qv4w0dks16pckVaOxZdIsyX7hNXEXXy/lQFhpC0Wlp87
         44Q39lmnquBPudsPoqkWeE9BA9G+xMFDmCHv/EYFz5TNs+SAJSNmv40mU5gRkbn2uUB8
         lyDpysNXxiF0phTsHp0MzcuB+obdA6g3majbvgkJWdgnPKjg173ALmQu0+hyN9Zwv939
         icsSXAV70OB44cnzlxvajxtVDKBj28kPh4fMumY0xqZ+ewOfDizhi7RA1Q3Exq591Cx1
         hYADihSQZKCZutcWwuRVcKpbGEDK5S4Gkl+3NR/WMLQoe6iXjKg97dMzbMBTfUvaBg7H
         oalw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211217; x=1796816017; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        b=hq+9YI2onwYe985Pc+EknJ01ikl+8T+GdNdcrk0wbTbEkYVGIH9A/WwEprX/t88r9G
         DezI4lriETTO2B+nSco5M7jLraBFPyKUVRisoZ3pYAMfchDxObG0u3dN4vhgxPFd53CN
         v3/QsYFWWO/dKalsV4qu0PHWmLm+cnbfhLrzZ4lClaDSU/XANbyvqI30OL4U0zp6Gxh9
         hNG95UAqwLfQemdLtx5vzmrIIRtGGqAHUZRd8MrZ34tLJ/hPT2Cuq4LzNjDNJLNvvlin
         qMZZ4Kga0ezwYVlTgbJ3NWh3BHKMR0czEuqbFdUKp3/Wwvwf4CNBU3a4S8SrR5cXfm2G
         WolQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211217; x=1796816017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6KW7AaNYtGSkNccMpXE0BdzWwfYPWWuuPK5+P+d8sdE=;
        b=qDcp747rB7+ezFGJzCguwyGhxE9QJBjvv7PaYz/MJydm5nuQjlVbRvFRmdR3tDiRJc
         iHxiNegoFTvReuTGIhe0dj5yNcYYUiDvFc9gmPH4nDl1GsSrpX+Iy3nz2i9gCfxiGNYH
         tZJfr1pIzb/BdUimIBzDU7UVCqSPoAY4TQWuk0nfXkRkmvT/PVrermPtmHcNrPKjViMt
         4PTi/glWecTnTbxVg4MjGPqXCuTiFjFn95l0RowxkrHUGnJrnA3545aFFD+m03uV26AJ
         NM/qzKbjzOJBgG45ptZZmg+9e11vBcitMe5tRUa5qH0rAsNYZC1PIzPRGrlDO1l/n68Y
         38WQ==
X-Forwarded-Encrypted: i=1; AL+hErGtegOZdmloydfpjswxyorrsUh/xqpj1HMifUhNo7KehUc0ffWX0YSCRHilyFdKcfQmeFYivdvjwitdAhdaV346@lists.infradead.org
X-Gm-Message-State: APuU4Z+Amh7rqzyXHNr/eLPEC5yi2DUUOKRZyiA/PRlmgd2c2Ka9x/uI
	VZJpK6syRIoRyxXeWciRbDBUYtkMa/89xVHk6v50RBPWjvbxwZL3fJ2UHR9fM2mg5NdHoNscay9
	KiuBgRIuvzkWCoAVP1xCCb5Ea7utfGEs=
X-Gm-Gg: AZFdTZfJfh/6WZp7/xsSfYBzi+dj4EJX8HmaXU2BrB4Q7OL3sMG57P77onfrDYY7hK2
	kJRnDHgsmBCqn385pjrqyClDorTuFXFQ0anHXbsW5quijyd7SOllFPJquStISe40ENUPFqpKxg1
	tcQSY7qzeEAKDlBTMj2ZwFufkRzMrcrv0D9PYdvXCBoq4LaR8aoFxYXRAYbdqRw6kbElDf33hHM
	kKIRJdBEL92CG/HcLPIZWta2L7jTYfjq7bKfw8nr2QaU1bC97xxnbaAXphPjdGMKPRvILUP9VVu
	+44swbCJJCnLv32jivW7SS2ljXgNhnonXHQoR2gKPsH4hdMvHesQRzkC3P11wArpgmfdMOZb0hC
	rYhoV2E6t9CHb3ZXlxfr6QyXd47CImg21tivgBA==
X-Received: by 2002:a05:6214:5682:b0:921:743f:849 with SMTP id
 6a1803df08f44-921743f0b9dmr552620236d6.20.1796211217071; Wed, 02 Dec 2026
 03:33:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201091256.3000677-1-zxyan0222@gmail.com> <37f2c70f-d37a-4022-a5d3-b2863db7c940@bootlin.com>
In-Reply-To: <37f2c70f-d37a-4022-a5d3-b2863db7c940@bootlin.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Wed, 2 Dec 2026 19:33:24 +0800
X-Gm-Features: Aa3M54rvxKKVfRYURMp8AYfDRxmPoCZhsMdXls5LNmBvK-DhsnxTqqZWXWS5C88
Message-ID: <CAP7veTLihDiX348nW-Jqp_q8MJCgbKqGpBe2aj8W_7vdN=jBtw@mail.gmail.com>
Subject: Re: [PATCH net] net: stmmac: remove STMMAC_DOWN
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Jose Abreu <Jose.Abreu@synopsys.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, ClarkWilliams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_033339_111898_C3ADBEAA 
X-CRM114-Status: GOOD (  30.23  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

Thanks for the review.  I saw the sashiko review result.

Regarding the use-after-free in stmmac_xdp_xmit() that sashiko flagged
(racing with XSK pool teardown): the old STMMAC_DOWN check never covered
that path either, so this patch doesn't change it.  Since it's orthogonal
to the interrupt-storm fix here, I'd rather address it in a separate
patch than fold it into this one.

As for this patch, I'll keep it as v1 without resending.

Thanks,
Zxyan

On Wed, Dec 2, 2026 at 5:04=E2=80=AFPM Maxime Chevallier
<maxime.chevallier@bootlin.com> wrote:
>
> Hi,
>
> On 12/1/26 10:12, Zxyan Zhu wrote:
> > STMMAC_DOWN was introduced by commit 34877a15f787 ("net: stmmac: Rework=
 and fix
> > TX Timeout code") to mark the window where stmmac_reset_subtask() runs
> > dev_close()/dev_open().  However, the flag is only ever set and cleared
> > inside stmmac_reset_subtask(), yet most of its call sites treat it as i=
f
> > it meant "interface is down".  That mismatch is not just misleading, it
> > is the source of an interrupt storm.
> >
> > On a PREEMPT_RT system, fault-injecting an uncorrectable dwxgmac2 safet=
y
> > error (src3 FSM RX parity) while traffic is running makes
> > stmmac_global_err() schedule stmmac_reset_subtask(), which does
> > dev_close()/dev_open().  While dev_close() blocks in synchronize_net()
> > waiting for an RCU grace period, a pending level-triggered DMA interrup=
t
> > makes the handlers bail out early:
> >
> >         /* Check if adapter is up */
> >         if (test_bit(STMMAC_DOWN, &priv->state))
> >                 return IRQ_HANDLED;
> >
> > without clearing any interrupt status.  The level IRQ stays asserted, t=
he
> > interrupt counter storms from ~2.7k to ~14M in about 28 s (~500k irqs/s=
),
> > starving the rcuc kthread so the RCU grace period never completes:
> >
> >         rcu: INFO: rcu_preempt self-detected stall on CPU
> >         rcu:     0-....: (7499 ticks this GP) ... rcuc=3D7499 jiffies(s=
tarved)
> >
> >         __wait_rcu_gp
> >         synchronize_rcu_normal
> >         synchronize_rcu_expedited
> >         synchronize_net
> >         dev_deactivate_many
> >         __dev_close_many
> >         netif_close_many
> >         netif_close
> >         dev_close
> >         stmmac_service_task
> >
> > The board then panics on panic_on_rcu_stall.
> >
> > The STMMAC_DOWN early-returns do not actually protect anything: the
> > concurrent teardown is already serialized by free_irq(), which
> > synchronizes with in-flight handlers before freeing the DMA descriptors=
,
> > so the interrupt handlers can run normally during the reset window.
> > Remove the flag entirely and let the handlers clear the interrupt statu=
s
> > as they normally do.  This matches the direction suggested by the stmma=
c
> > maintainer: the flag only causes problems while the call sites already
> > work without it.
> >
> > The remaining uses are covered by existing mechanisms instead of a
> > dedicated flag: stmmac_service_event_schedule() is already guarded by
> > STMMAC_SERVICE_SCHED; stmmac_xdp_xmit() and stmmac_xsk_wakeup() now tes=
t
> > STMMAC_RESETING, which stmmac_reset_subtask() sets before dev_close() a=
nd
> > clears after dev_open(), so the whole reset window (including the
> > ndo_open() half, where netif_running() is already true before the DMA
> > rings are rebuilt) is rejected; and stmmac_reset_subtask() is guarded b=
y
> > STMMAC_RESET_REQUESTED plus STMMAC_RESETING.
> >
> > With the fix, on a local board (dwxgmac2), injecting the same safety
> > error while traffic is running completes the reset cleanly and the main
> > IRQ counter no longer storms.
> >
> > Fixes: 34877a15f787 ("net: stmmac: Rework and fix TX Timeout code")
> > Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Link: https://lore.kernel.org/netdev/20240327110142.159851-1-cathy.cai@=
unisoc.com/
> > Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
>
> Thanks for working on this. The commit log is quite verbose and the
> "why" is drowned in details, if you need to resend when sashiko/clashiko
> look at this, feel free to reduce a bit the commit message or even
> better, write it by hand :)
>
> Anyway,
>
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>
> Maxime
>

