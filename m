Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257BA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4RD1tujw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X/sl9cew;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0upNa9W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=; b=4RD1tujwg0DyQ3
	FltVr4c5/y2YoB+AFYqbIF35KvnAMDMdxjaKyWygv3Ks9nQ9jC8KQrBQIsheCIor1o/TQ/7T48erf
	sGtYJum2E2mDyNRDX3w4ayhZmlJCDZcF2WRKNhwfEFoXVb9nGpfeKMDzjfiWdiqAUNExfmHMOjo0h
	KkuOhOcS2CzvNwcytizAnvYZ/wLPtNIfBZGvyNY6kbWXl39YD0WOeftumKckGv3vzUu6Jdr+IkOvk
	+Nm//x3F2IaF8QNMYtvxBE227IiNVP6EuCPT8RJCxIjekEMBNFW/BhH6esdJGe6aBsjrv7AkFVKls
	lRW2GofTuHENQngJHxKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqzH-0000000EBbL-1BkY;
	Wed, 16 Dec 2026 15:32:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqzE-0000000EBaL-2bN3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:32:13 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6283380538
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 15:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=; b=X/sl9cew6o+4USjT
	vEU16SDV2Nxlw/WMpMfbEjLfqNzYVhbMqrMrpKs3uJBodCRlw5F0wYMECnD753D6
	02SvcB5akXFIninftt8EnQUOuQL61Oe39TWDvFf/edLUilcOjb9a29nMqna2QSZN
	Awp9ZlRE0/B/EbIGaelH5j0+3MvRstn+mVXpw/vMxjOizRKzc0HHuaSTir/mGbl0
	INYsQIOGaZq0q27r7nfkA+8fnBwIbBfyEdsy5EoYKWzI3y6dsujA2RD8HPcG2uo3
	u9DOGPek4uwWQFQYS+OCnjUlEkRZ03+e4OKybQT7YTm4yGFLIWOlSfa68nW7SdVR
	CDXE8A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9sa5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 15:32:08 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e1b177df04so1501211b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 07:32:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435128; cv=none;
        d=google.com; s=arc-20260327;
        b=g0PKGuKHL1kAv8HcJTXsZ2cVfPx/3Jgq2QYTeGXEyB5oyFx0EzOPvJ4nQeQUkzj71R
         DtrCJPKJw6BRO4JZ8ls9iFQ3jXMq+MojXC+4qFGUjycaa4zhCbuDtUEaY969IDiuZInu
         woMCaznMGCze5QtV8OuKXb6jmnkx/w8MYYrLQdBCo+v1jmg92OThfvp7hM/Q26Neij3H
         zLG579D3ebmBRy2BTaaUVPDlRgBkxJ+hjz9sQvKHc55LN/L0XwEbmUakwZHFAN1BU1xx
         4wafcKBntu424yDMAPNhUqFxiK2F6rc4nys+MfH/gp0pAW8IA8j1sP38uwDeYo4v8OUN
         8Amw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        fh=n5n5NOpJkTE89gtY0QOzbteCa0OXTTXclXwy/suLBxg=;
        b=T5sqYVnwcQlr1dCJkpQBCFY1lMC+/29i6WTPiYXMHuA37kamBUFfLeakFHS64cs0Hz
         VGWW68Z+sMpmaFp0Jsoacin8qqXW+WUC5VHa+sdC8MvBbS1DbvCplDjunF69h7OZi0AT
         Q8lLC3lrdevUlbigw9DJM2ePRPSYTZpTPMdcHJqHfqFVqeX5jOrevOPmCL2S9siUZJPW
         VVQNBf7x5NKxsi9SBcaks5uZsU4Lj+tQTP49TltinBbz/w9Oys7ezG0sN9112228GRpg
         NKBeSmhu/nVZ46Kq25MUlKMXm3UCLEqwKevmUX24trWRxqJqT5tmkhoMp3E/1YYOEcM7
         wqfA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435128; x=1798039928; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        b=U0upNa9WiHuNNSO8tZRK3rmtYHTIQExwKTWiXVNfwzs4Vy+u17pyDu+N06vvIuQVyi
         k8J+aBoYsHR5RcuN8FMyYXPdGekusYWGde4ZQstzOoJkhgjM6HA+XKUmE7hAjO3dAgiJ
         9rSIYMGCOPVqpddphupcGKOBHfoUGdvRMh5vq2tzR9uBEgliF0nCmsLd36HK0tnuaRuN
         YMsRIy/h6IraiSLstO8UZ9NOcOUG+G3JiQy9RHgBDw5FtfByJ/V3Dy8w+TSnsncQcT64
         4phqWo3Anl+D0E5M54ny5a0ZBITHFqT9SXJlI/fBsviaYdmxVibKUK6xk7qlHX0YY7/0
         z2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435128; x=1798039928;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        b=JRzAb1juMyPJXmz51QxfX0bDztPos9pWUQk1pTyYs1SQ38VRXbvxA/qJ87E20XPrM3
         Q74PQ+OS5Xhw5UOqEthrea1hLtK9xHfYj8Izddy0KGo/TudIZoCQ3ssh7Q0WNfruiamx
         KSm6WMpxM5tvXk8aPLafprD7ERxeuN/JMPiWkPOin/VbKlmhQ7wNdD0GRDKswEMeSLa4
         t1e+xpXAN+9fmrlvLFaKxE1pBGZ2CoSd8Z5OB3jw0fnMmBaC2lAA/HVBb7kxDLWMv34/
         BMiNqrZzBT2KeEtDJJ8sk6K785NWuHgsgKLaBtz2kQzWSnlPBi5qrPSHR08Q+Y4zN4eo
         PBrg==
X-Forwarded-Encrypted: i=1; AL+hErHUV7eNvTNJPKdDtMENRVYQb0UQg6lSsGgbercs5KG0WV/u5YPAy0fHmE19QdRSbf38RCAjMx8XLuDYag4hfXMb@lists.infradead.org
X-Gm-Message-State: AB4q+uHziFXJ4VeMRqfJgmBivjfi13l6rf9rDGyLHtlE8Sm6BCvTAWPC
	KtPUDXxF9hgZzUPSaD/G+h1m53fI7sJ+qeM4m+KBTuOGrh/je9uQQ8bw4b0JZDadk6BzGzx+Sjw
	mWFk5RuMA2hPnMJhwlMtYMIJX5rvrrkmeDCvixpzX2Rk3+UfbWzR0oE23Q2/osPeLT0NuHs9WFQ
	U2WegjNnIHI5t77jucDVKx887Cs6NVEOlXsCL+hjTDj8Jld6S9GKrK
X-Gm-Gg: AZFdTZehjhbfyfEesNbCLMyghzq+1nAKavInN9ZTPPqnj8s5MRFEryxl0BNUSkG2leS
	B//3eE5K1eiuemiPFG7g5PUM1D3R00R3q5F4oxYowRfckIaaaNN3TfYFs0KG+4TNdfPE1fillSc
	B7TeN59X9k5wmeL0E+xlCih6xL4D9NE6XQOMUeM8kt3MAsE95UAan3q5Hk6X0opTPxMO7n
X-Received: by 2002:a17:903:98d:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f51f23cff3mr25083065ad.41.1797435127888;
        Wed, 16 Dec 2026 07:32:07 -0800 (PST)
X-Received: by 2002:a17:903:98d:b0:2f0:21d5:7cc0 with SMTP id
 d9443c01a7336-2f51f23cff3mr25082665ad.41.1797435127382; Wed, 16 Dec 2026
 07:32:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:31:55 +0100
X-Gm-Features: Aa3M54oNUyuHPAwsOPY7eygA1I4_fzuMCvzyFgQh5vxzs-HKhkmfX4wSQWjDmOM
Message-ID: <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com>
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22aef8 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=OQqmx2codgoiUXTpA70A:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: N_C8JEF3QIJNazQlq-3jiEvCCW7_uwkd
X-Proofpoint-GUID: N_C8JEF3QIJNazQlq-3jiEvCCW7_uwkd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX3JdtdqXJZ/WM
 EMz8yUaOOIlBFJ7UuHqGlvni/C5OWWur5oBXOudwcP2nf64f9sKfAcXNEcVSXRmeZYuDalMXAZu
 zGnFH7QyAzOEcftUgp9IqlpIqcEASgo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXxrg7UqD9kHO8
 fqBz/8N3DnxqOH2Av9p1Mj1vPs0nGLCEKZWh6TEHQCd2HzfmQENkS1d7h2S0t3j3/6T5WxvHayP
 GR4ObEgRkLcFpEY2HMny67UA0xD/sXxCdUwBB96vZEC2bCR2kJrciZYNvmsCm2nka9zcrVG4kPK
 P40UgoyKfCfnlrgWyYhjiN6fwpJnuNfs+m6+qWiWBSLBWEED40JuuNdUUHL4EOfmJ1Zisa66GI7
 iRzXb67IbsiSyd6V7SC6gyzfpEwUfiDyGz99K90iGlfqWQxBRlg0JnpKVM0kwqBbqKU0qNQjNUu
 +xt/xIcNsoq3qeXiHYV8bKq/NllBBQqVx1iXrPg/cOM5WhGdCLMdQldIMMn4ehBBgkKABTolXdT
 b8TwiIYEy0rN69nP7tQt17UbmLrA4o3TbXTuEaISai91HZ26PwA83t5x3MwI3GwZBkKdSJcgwCI
 0WKUb2dLrS13EShLZuw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_073212_663012_755412B6 
X-CRM114-Status: GOOD (  18.00  )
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 2:25=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qualcom=
m.com> wrote:
>
> While working on fine grained sync_state support for genpd I stumbled ove=
r a
> couple of related problems around how the driver core manages the devices=
 and
> the corresponding lists for sync_state. This series addresses there probl=
ems.
>
> More details are available in the commit messages.
>
> Kind regards
> Ulf Hansson
>
>
> Ulf Hansson (2):
>   driver core: Fix race between sync_list flush and driver cleanup
>   driver core: Fix use-after-free for devs in the deferred_sync list
>
>  drivers/base/core.c | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)
>
> --
> 2.43.0

Danilo, would it be possible to pick this for v7.5? There is no need
to queue this for fixes for v7.4 in my opinion.

Sashiko suggested updating the fixes tag to 26e77708fdc2 ("driver
core: Allow device link operations inside sync_state()"). Feel free to
do that when/if applying.

Kind regards
Uffe

