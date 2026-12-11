Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1167A606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 03:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ubk1gXUn;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BtBByqAl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=; b=ubk1gXUnhhgmcI
	eL8ed7GexJqIeuIFcHlKHLvd6jR18ZoXO8v6wCRSh92Z37HFd+1YtHk4P+0JssRIqrKC8qrIyYZZr
	NRtypeGLyCMx8yuV1hh1A4A776zRQ/ka68LDYbwCn8Dogmanl8J+VkzgLEWc1AApGrUmyUeZmGEHn
	xbk7ME5dLRZfl/A6PX5OXODjLp+4m+7Fq5T/hk8W3YQwIJQp/dv7JXPdPT140poXF+jI/COD9W4LK
	XVkdOfynJt/iKIdNNLzBr5HVCrS/seJfUJ2Ti3ijLIlWBsJEmA77UsVRoQ5438jACXnTOGccTDUcK
	teOZb2lLNq4bGGRmi2EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrbS-0000000HD9e-42y8;
	Fri, 11 Dec 2026 03:47:26 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrbQ-0000000HD8v-1aHJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 03:47:25 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-8470d7d430fso286219a34.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 19:47:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796960842; cv=none;
        d=google.com; s=arc-20260327;
        b=HH0vf9M3cToiDKOOle8HiEmu7wfCNiG/EXT7tajrB8ylBvyN2nyhUlhgeoed1Jmg8X
         RM4Zd+4y7fV+KIW642HDLHwkpqhhZRnOYYJXyXp5V05wXgJzW6kLJ3Nw88Yi7IARMqAF
         hNGEZ66QFgWYur117U3CML4B+RoX11pnnlzVUaCLQbDpLqSnLPra1JoUIazYtkMh8+WD
         EmNPQ5KaOxa06dwYD2Bnkt+SMhDDJaTKT9sfcnyYJY/ttmTH7IOT0vvcZ6FV1uxB83aA
         0tjWXeXfIVi7eXpMnoItb4aewhxIs2mGMOy5RHj/sG+FqfoWcJtvh2d+g+qImQGH0Up4
         wh/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        fh=fa6QCeC7AONL9hz3rHF0ReCfXleleE+neaJMIWkRPR8=;
        b=hgH0u4WL1+nxGcHbfFjoKefxC5SpaFNtugWxj9UbwNJn5k8Qn2JUeguLzqNYaqPvHg
         zVl7w7gFAytekSAfelLz6tClDUC7ICcmxOXawEISBLyl5Fb+44/YMKFYXknNMb/uxc5d
         dTNARea2qhZX86PY8/d0EWoEN7XSGzlQ2IaBmHvwjWWy2FLMPDMAxOA6gto0wjkR/Up1
         ORmqrxdUO418t+G/MIIF7UzPF5kNQWtT7YXRYztxpcKHqjG1WkWXcTpgTqkzXWnQag+w
         hDPaPIzcX7Bcg6BTZlWwm2QTa8QncoEt1I2R1+s+N2nwccOBFpdj3aHvoWkHPKf6fKP7
         JZeQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796960842; x=1797565642; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        b=BtBByqAl0ZFOGTpIHaBDFNcK2k2k8ZL6ULRnHwZS3EYW/r8ehf0fCa6QI8XQ3mtO2q
         lD0UvYVT1dpFYYVPMxuu/cSzXjfmgO3UrKEN+iDUls5Gh21DE29Vz/n5F1+lro/fEZbM
         dQeHZploUXp60e9F366MHklGeons/P9gIXb/MXIUbMHp31qDx1hI6v9M1m2QaW/C2Ekb
         x7JPTff5ZNECi8U6ssWjP4ZiBrfh/6Gzmhhq6PE6ifJzSTpXQ1dL/PuAopHTQKdT/Nfg
         mUj80Oy8CBLCfRuMgyc+9J+LyOY8lqoaMz/RGGVYN78gtS5jAKxtChQ/IL2Y8ysHJsPM
         2Elw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960842; x=1797565642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdQr5CL+TwmTFEBtNx5egidfFzoOA0HEfgoqSLuwtSk=;
        b=DbfC2SOYKeryq5CbNDavImnyvgn8Tc+BorgBAsO+sZnvVV/NmCY4Tr5j7p/5PBjeqe
         w73KNpLU8I/bTjHNC5UQFeJSAFKD8Y2RG0dRl1x5qjHdzZaM8xpy4t5D6/7bbHwy8Svd
         YfY84FFHa0VTUBICkmeJAuL7A9KnwOKdPPzdLM3G5CPeEVJFbIwysGrFu7RazHpmeGSS
         ESCbULsQuGsNKLGwlDqAnxH3dvXndIDZ9oBb2Xzmcqs0zcOLsPDhO1KZiozj29notsuD
         LCEUlfeBrIlPujmaVrMV78i/tIxeRpJ7vw47zPDbh0iw44b+I/EKaA8Y6Ip9/k2LToNf
         Lwyg==
X-Forwarded-Encrypted: i=1; AL+hErH3liwCFHYVRaSuXrxuXxItRBCR8yZOVh4kXXfSS5h/ZWfI37aT7F1VB34WXpWQiCRvhXWvWkBHYese1jrxkcCe@lists.infradead.org
X-Gm-Message-State: APuU4Z+izmSaFsn9CcN+bC/oQWKgu+Mx2t+6pEOXVQB0Tku6pEC6l/Tz
	iKT7FNJ1LNG1jGjOj3OMW/CmC++P1A4llCXvwvQXLSuZtVJRBivgnAjyolnAhy0/IyS48D6BZhI
	pEzSwNW/zgSeRU4UidJKAhHex0jhSRPPzYJ2gBl7Aig==
X-Gm-Gg: AZFdTZci89uxgQVeD9kGVG5a1yyqvVheCwjgn915wtt09QoUNOEXV45/65SioFCWroU
	KUvxLcf+EbAdpwvW6CQ4K8B1OZUkF+kWfpcB/1TR7qMy/JpicF2mv/f2dcLltXviDovhlHZwHjO
	bC9BA8WdBzVIWfv5hGIGPiRsNFyG3OsI2rTU6qksavp5DImmYPOXjIxxs+Ca+Ohasnhz+FNjg9B
	UpcEBJ5uUUc8vR4ybiJFh6E5Rbdw5hjeSoTLoiX64vwSwS9++Lu+SldFVrM5PLNhAFTWsvEHUQT
	dVDzrSYWOTcHeuQwpubAh1eXxiIs1TDiAi7IE37NBmvf4qv+NNPnjzrf1YLw4yGqTEpwaL0gaMX
	V2XpY8IgNUixO6AkxnVEn7G8FsTL8szOP1tZzNjcr
X-Received: by 2002:a05:6830:4494:b0:862:b109:249d with SMTP id
 46e09a7af769-8645bfb6bd7mr1840939a34.31.1796960842500; Thu, 10 Dec 2026
 19:47:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com> <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
In-Reply-To: <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 11 Dec 2026 11:46:54 +0800
X-Gm-Features: Aa3M54oShJK7GkFt3390MS2Er52VUkgPdCWp7mZ9vUMyTiS-asgC-JEMC959QNg
Message-ID: <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: Yicong Yang <yang.yicong@picoheart.com>
Cc: atish.patra@linux.dev, anup@brainfault.org, will@kernel.org, 
	mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_194724_446630_80B5A549 
X-CRM114-Status: GOOD (  17.95  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yicong,

On Thu, Dec 10, 2026 at 4:44=E2=80=AFPM Yicong Yang <yang.yicong@picoheart.=
com> wrote:
>
> On 2026/12/10 13:50, Yunhui Cui wrote:
> > After unbinding the riscv-pmu-sbi driver and attempting to bind it agai=
n
> > through sysfs, a subsequent perf_event_open() dereferences NULL in
> > pmu_sbi_ctr_get_width().
> >
> > The built-in driver initializes a single PMU at boot and has no remove
> > callback. Unbinding therefore leaves the original PMU registered.
> > Rebinding fails with -EEXIST, and the probe failure path frees and clea=
rs
> > the global pmu_ctr_list still used by the original PMU.
> >
> > CPU PMU drivers generally do not need manual binding or unbinding. Set
> > suppress_bind_attrs to disable these sysfs interfaces.
> >
> > Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU=
 extension")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> > ---
> >  drivers/perf/riscv_pmu_sbi.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > --- a/drivers/perf/riscv_pmu_sbi.c
> > +++ b/drivers/perf/riscv_pmu_sbi.c
> > @@ -1587,6 +1587,7 @@
> >       .probe          =3D pmu_sbi_device_probe,
> >       .driver         =3D {
> >               .name   =3D RISCV_PMU_SBI_PDEV_NAME,
> > +             .suppress_bind_attrs =3D true,
>
> reason for not fixing the legacy driver as well? the
> issue also exists there.

In my opinion, the legacy driver may be cleaned up separately later.

Thanks,
Yunhui

>
> thanks.

