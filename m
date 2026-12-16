Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AAE606A6A7
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HjkbK/dj;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=yN5PY6PK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:Cc:To:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=; b=HjkbK/djAQYPDn
	kBGa23Np2MBwMyINgIu9IPHy6WuYT+ex166bw6LLTZva90XIgQKGKAPTwyw+/s/3W3hIoioaBa16t
	P4lPjhcZ+5IeZjMOTtGIbU1qsGdJAQx57drOJ4Aq73Gf+yEZzcN60TtpEx6eazCRLPVQ3gTMxqmVd
	I3lX4cM0Vrwq+XHLqOrjOEkFsrbyXzEgQSpJrwytnKkACo/TH+ppaIq7tIG6kxwUzxjtEVj7QjoWe
	RXJsb9iTMYSJBodjA+nho5Z5WRohuIZ09sWVPK9YFrEHlw0fQJK2J/5QxBEPZtOonerXkQnatRsEe
	Ro4cQSXHoPZU+NvAdeVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlOL-0000000DA4t-0mmX;
	Wed, 16 Dec 2026 09:33:45 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlOG-0000000DA36-2yUh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:33:43 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so2646702a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797413618; x=1798018418; darn=lists.infradead.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
        b=yN5PY6PK1cnbz6bnkulepl2QxLJaIE6RYfAdtzHytv49mXJGfZD7r6xiAj5ZY5i8V0
         73FVhRMXNZOkG80YdvhYaz/jwJ/wgHwdqzXhLckfxmgJc4mCizq7cbQ/ueCz5aherxwW
         KOtby6/mq/vM4erKpG0u2z7m9naFLvAJWDO33eOqrJS5/GA0+wnOFEXiPkktJLCKaWLF
         3FknWull8TwG6ODW6UHBpsWu+kq/QzftJu8OILYgQkP1Dx4/3j7eYwQ1tBOGXrkCpSiU
         +/J0c0StAQBtwPnPGiOeArU84cN5KH138Mb0nu+NVrGwYUnzI1BJlQIfqd0RMYkGB8dI
         kpQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413618; x=1798018418;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
        b=zEKC2wU6LmQYEOVyNKUHtO0wchyRG9sVWQi3LFjcfUDndCXIUfufFZf950NUqsHlIH
         N8EpPTtxWiKWV2N52gOn4B54xPeHVCrdl4s5w8hByNb0KXxtN3+2zj9dI9oIn5/XU+qN
         YlBSusfxKKSp5lM48jAbVswOnJgObGdwrO7hSieWm7nmeiZ0JvRzFtO8Fgm0b32aKkDi
         fifoY29nwrzpwSalLHG6dJJBdoLuG8vEXHu6D1bs4JJVS+kSlg0rVMky2kYV6atiaEil
         0lLUhjvaSoOPVAxnmyTQ3tGS4V9KXYkQuDNmAt0uMMMk9UmhUKhZ3a6/2ytzqPIY8xsS
         emVg==
X-Forwarded-Encrypted: i=1; AL+hErHdU3sM0rk2pXUHHp9PrOnpfGcL2qTmR/ad4E4u9FZZtajsQffbgyvpoRe+JHKcAAivg6oKk8CkHrAgTwK05CY9@lists.infradead.org
X-Gm-Message-State: AB4q+uFuf3+Xw+/zyU6UApdNR3lsrakLxEdByeArZgsQnC2u9LrPKcEZ
	Rq1ogbTpS7k4tUfHQSAmb2YjTtozc4ZSVhiWtBLG0ZC9R7lGPG6kD84TuEwWyPVmZbk=
X-Gm-Gg: AZFdTZfUmgsXmC7ibHWItKhHxl3Am2KQg6F3mmRx8wiQwMjghoGO6TGt630x2gRUOPp
	zJABc38P55ZNfC2LEzGEzGUsTGpK4rbFfjLifKaqvJEV2TPW58xBqS81dLrmQz+q7dK7pX46mEg
	9F1KwzF7inTvLLlXtGY5goCRqzRS/M3cZVGCPcgPUzFG4TG3pV9uoNkV923+nsC+7bdoZPMioUp
	eGBWxA3HAEK7wABUAucj8yyyDMfZEwFyvmQK1CfSk5IzkX8OUoxr8tuECAAfGycJSLfGmoBZRw5
	ZwqWyi6/39JIwuOUPO4Xsisi4SqsWHmaEV5VmuOZhY8d4+he1RQF1D3YFd6sMv5LIfu6VRewppQ
	0m8UCQ/dbFWscn3jRk/6GNhE7cBndPg1T0VMyRs8UsByDLQgDuJAeK6UoFFA/ITvoUQcnB76yXe
	QU3PNY6bCNh2o3pHyBG4mEnTCkUck8tOz0CVVPm5rxP7K3vmXBQV1wENDqu8BI+Hv6XPnowjq91
	ERMNaYeB82gNRP8vg5FV2RF0XWi5mIvcDAnhzMcNCoA5ACBZN3Mk/xDOxhshXlQiqdsZFGEEK9g
	e5/4FviUCzhxVmhaQSX6ZO1LMovdVyl3CqoMF+PIocJelwRzJYNeaiIw5tnrEEkVFw8f8ced1BN
	xsKuNrkePEIKeC+GOgLY=
X-Received: by 2002:a05:6402:c4c9:10b0:6ba:1331:9314 with SMTP id 4fb4d7f45d1cf-6c92f210fefmr1080968a12.4.1797413618693;
        Wed, 16 Dec 2026 01:33:38 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm531922a12.27.2026.12.16.01.33.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:33:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 10:33:37 +0100
Message-Id: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, =?utf-8?q?Micha=C5=82_Szczepaniak?=
 <m.szczepaniak.000@gmail.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com> <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com> <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
In-Reply-To: <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013340_849370_590BDBB0 
X-CRM114-Status: GOOD (  15.31  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Konrad,

On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
> On 12/16/26 10:03 AM, Luca Weiss wrote:
>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>>
>>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, =
GPU,
>>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU =
v1
>
> [...]
>
>
>>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>>> for this platform lately :(
>>>
>>> Quick self-update: tried with this diff that I made a while ago and it
>>> works much much better! When starting up kmscube there's still a hang
>>> but after it works.
>>=20
>> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =3D
>> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>> that's the parent) is what's making it work (with that initial hang, but
>> still)!
>>=20
>> Dmitry, any clue what a proper fix would be?
>
> oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
> gdsc vote on that (also on a4xx, but not on a5xx onwards)

gpu_iommu already has "power-domains =3D <&mmcc OXILICX_GDSC>;" in
Dmitry's patches, so it should already be on when required.

And oxilicx has set the parent to oxili(gx), so that one should also be
on then.

Then I'm thinking about gdsc flags but I don't see any reference in
downstream to any flag that should be different. I think I've seen
patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
sure...

Regards
Luca

