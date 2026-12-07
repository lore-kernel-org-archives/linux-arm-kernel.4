Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D049C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GVqV8IHi;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=duL/zbSV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8BsQ5GH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j+FbMVnXf9T7n+mHNKoghLjGsxeSi+IkIjNVxje7HlY=; b=GVqV8IHi0q81Js
	EbmfaPyBYVp2GkTm5hPggmIAvt7Ov/3oIDSQc1clr2k0wAuUOCkNA0wlWW4uyOS5HBhNAP9rmBMay
	ErXYaT3+mZ3f70IDm5MVPvUQJzIAlXXUcZPjz/hkcvBZ3zCYNnqQGxYMEKdnXP7ImDkdEdV6/51mj
	JDS0XCEBR1b0gG2ALUlUD9lbUnQmFywIUOmqDLkotQ/trLlWeJcSH7IVfwMd2GFy6JpmyVQ7uCQjm
	JRVLDGk/aXAfERosfkQqX5MY0gk7ya+ZlyW5+m0+K4i5Oy+++6sOhSM5j4CyaU/FijVza2TVCmIS+
	vPSkGRbiMThb3YPnivnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac7G-00000006cCz-0pxd;
	Mon, 07 Dec 2026 17:03:06 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac7B-00000006cBD-3As7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:03:05 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVAVw788649
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 17:02:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j+FbMVnXf9T7n+mHNKoghLjGsxeSi+IkIjNVxje7HlY=; b=duL/zbSV2ySxntpZ
	EBVSRsMHoxuAHiCMuuXM789Rth70BnugTi2uEIrzy0TSlZZ2BTAU0EV5+gTM5EPH
	6O0aTp0UCZK8A7S9cT5hDBffDGKQDf33xq6UhvjVqaZYh3xCPctesJAOTG9zD+KF
	6rCrRkJbmnIcZ2SpkK11im2KPsADCHrNUhLDCzs9pUYxVkBblvTibpcCvlX6pq73
	J2yL3+fcbro4jPd5eyGfMMTeVVQSijP2pl0EVXe7doIUmEHAsYqF0XrLWWQCwxUO
	cIfcBRYomLOKTvpiT5eAiKeOcd3+eA0Kjhzff/wFMsqktyQiwlsgc4lyZT3HFC5Y
	gijR+Q==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt1rcj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:02:59 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8255327a28fso4529543a34.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662978; x=1797267778; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j+FbMVnXf9T7n+mHNKoghLjGsxeSi+IkIjNVxje7HlY=;
        b=X8BsQ5GHNjyPr1B2OKiyFEyzClnSzwJ6dL4EuhCtll2P5hXzSQj8v/XrxQdmNSxy/S
         YTjXhArUG6aMo45/3SKulsmj3g5TSOdPsg7Po/ZOxAi3khMUw+J5EPfJPeN+tgA83NOh
         VrUJ0AHgEyULjJNrSRCxrdyGadgHVWy09GQVj7qe27ZBkvdzr5vVPotmSB+GrKuZmOzG
         Irr9kCmnA+irwV83j4n+mosyYdQDbAXBPFtTHRBjrjgcECTCxpEoontROSNW5SkqtgUM
         +LQKGrvkQ3DzA9nBTgjPc35Qc/cIE3tKMULafRyaSUH87S5xeGE7r/ITQkdyH5t2Tg8Z
         dSxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662978; x=1797267778;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j+FbMVnXf9T7n+mHNKoghLjGsxeSi+IkIjNVxje7HlY=;
        b=HiB8k92CSZP5/eH6MNGZsywgW05Mze68S4CdaNsct1UJPwbyL9xMb9jRV5Ok7WYqCp
         0yv/bMBaTVXFxnsVGubfdK7yGx2UTyNkjyw1auft51FZqMsHwUTjL1AjLL5jvlmbhVwi
         ktNmp5NyQONNt1oQNACH6smVoO5w+F4tdd1dcl1pPjv0jgw5nbLFAZaqi7YAk0tEKeX7
         vV9E7jhtyfGOU9CSN4aECw+nqOYdmv0BvhEkGZ/I7IIQ+P2Trc2OOLxV94vQQukfcKXp
         zTAruN3R1EEUC0tZS2OehHDnM4LkbZM957E590iswaJeNqdT8YFPYDomrvSOPiimofT9
         rCgw==
X-Forwarded-Encrypted: i=1; AL+hErHYt2W7Pjg5N0Y/CFrnMAOHMLq21q7VzDpRE6AhtNTwBzV9Wc62JPYpjnX0Fd+WdlhDDqyi1nt4cGH+wX2UU7WC@lists.infradead.org
X-Gm-Message-State: APuU4Z+Ni/t5DIINAJLOAMWaJKrB4wlhPRJ7QrWd8OCCeCidq1burOHS
	ISyxYlyjJiIKyHaUtRFPwlRSn6GqvvjiTdZKNnXOfu6bN4kNHMCxwhD/K1sZ01ptQ9AoL12tavb
	HL1twBKw6RWnlH4b81inKObvO2w3PY3ihcKYpBwL0piZuwl4ZaJ1cYHfEUnqxMXVqaadCXuvm/T
	RgZmN3hlG23g==
X-Gm-Gg: AZFdTZfi0qvvTUJ+A3iQ58MAc00lSoUaSDlNR4T40Ahx990QfKnKhkthLMnVYg/yWVb
	90kkCQFJBLyp3RsdwPmPhfAnp+vpINDeRmeP0eb6agwk8jT5p2nkr0WRf16DTiUcMiQzfR4R4qA
	8yE2R9gnMfVCnWtyluvsgxgLjCJXmBDTiqSzoRKb3wGxAqpOfFcFOiOigkwfiyXIFgzkoJcyjG6
	Vi0khPnXFwnzUVBZNoVvE3PdED/k8s0TdTIZHNZRnMxpmXx5IbwjgkyAl0QiVpcwkMBxsE90dFK
	6T7j5PNVMsmY9/dFpGfWEpc/90257Q6F09wd0XDEbRlvizDAYfd2i7Kmxm1XzKZ4rHNY5lNM/fw
	Ny3iUTga9pekWiPlw6QDoY6kWhafq55MQhV9fNV7627kkwz1RnLK1+qdYkZN+y2C2teBFyqQB
X-Received: by 2002:a05:6830:2705:b0:862:bbbc:364 with SMTP id 46e09a7af769-863f8a090dcmr10743329a34.25.1796662978341;
        Mon, 07 Dec 2026 09:02:58 -0800 (PST)
X-Received: by 2002:a05:6830:2705:b0:862:bbbc:364 with SMTP id 46e09a7af769-863f8a090dcmr10743281a34.25.1796662977856;
        Mon, 07 Dec 2026 09:02:57 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8312e24sm11460946a34.17.2026.12.07.09.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:02:57 -0800 (PST)
Date: Mon, 7 Dec 2026 09:02:52 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jiri Pirko <jiri@resnulli.us>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Suzuki
 Poulose <suzuki.poulose@arm.com>,
        Steven Price <steven.price@arm.com>,
        Sami
 Mujawar <sami.mujawar@arm.com>,
        "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>,
        GONG Ruiqi <gongruiqi1@huawei.com>, Jason
 Gunthorpe <jgg@ziepe.ca>,
        Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 0/6] firmware: arm_firme: introduce FIRME support
 for host attestation
Message-ID: <20261207090252.000015c4@oss.qualcomm.com>
In-Reply-To: <axL0blLOaEtoika5@FV6GYCPJ69>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
	<20261202141657.000002ba@oss.qualcomm.com>
	<axGd1rT5M64jXE0M@e129823.arm.com>
	<axL0blLOaEtoika5@FV6GYCPJ69>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXyE0Sz+Utd+Qw
 aI5n+scDlEJ5yY9hozWfdg9R52tV631ELE6vO1SNvrDLQ9et7oMkrOEZ4MwW2LTxVgu7qMyB/Hk
 Yf/PCW6R5SJVDZpxs+qpAtZNMp8ZjpU=
X-Proofpoint-GUID: EnIWHc936lt6AqKQQMLdDdIZXjVIBaBR
X-Proofpoint-ORIG-GUID: EnIWHc936lt6AqKQQMLdDdIZXjVIBaBR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXxPYWcDGxD6vh
 pe03GTmjW+kr2B01QXc1hamEIWf6gJbr8mgezRD7dgr69lRT8Yih9TqYpWym/WB1e1FoPPvwlMA
 BLpo6qzqUB6Riuxu9PlIEJAhHud5tBzvi4cPy9HQTsxlzjSPhJObFVKyz/D26y7LtfStvkF7xWY
 kUaoJKD2AaxZ/NWNGUeVgzuN0Efx/HIqV3rX7l0j2KBHfQ3SfVgdbUhVUEQwpjQv8x4Us812OTb
 HRuGnzEmTQl/5hBJY2XJifKec+Ox9uqEqp16U8rqT9ZsVa+ODCUdtA/Sczrs1lEWnVFkCRHy94v
 682dkeSd2lx32bcydCrDJAygoUJGqeSIUn8iCa279+Oo8PPt9aPH1mxNRd7oiXtfyQ71u6VSJMv
 OGopal8NQ+Dc/JKXKK/8IX41eOupgjHYu3iZoqKttQl/4mKfmr6/aUmYVVZm0OcrHoTZjSKhen6
 xjx0MFjfFv0hxI+bImw==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16e6c3 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7CQSdrXTAAAA:8 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=JfrnYn6hAAAA:8
 a=i0EeH86SAAAA:8 a=9jRdOu3wAAAA:8 a=NxiFQ4YVfFGro_XjMJUA:9 a=CjuIK1q_8ugA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22 a=a-qgeE7W1pNrGK8U0ZQC:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=ZE6KLimJVUuLrTuGpvhn:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_090302_939072_B9F33D9C 
X-CRM114-Status: GOOD (  35.31  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 18:14:26 +0100
Jiri Pirko <jiri@resnulli.us> wrote:

> Thu, Dec 03, 2026 at 05:50:30PM +0100, yeoreum.yun@arm.com wrote:
> >Hi Jonathan
> >  
> >>   
> >> > This RFC patch series introduces the arm_firme, which provides
> >> > the common APIs used to firme service driver implementation.
> >> > each firme service driver would be implmented based on the smccc-bus
> >> > with common APIs and add firme attestation provider with smccc driver.  
> >> 
> >> Hi Yeoreum,
> >> 
> >> For an RFC I like to see something that tells me why you don't consider
> >> it ready to merge.  Is it spec isn't finalized, or your have questions?
> >> 
> >> If questions I would expect to either see them here, or a statement that
> >> they are in 'patch X'.
> >> 
> >> If you are just being nervous about reception hence RFC then don't be!
> >> Lots of series evolve a lot after the author first posts them - that's
> >> the normal process, but it isn't what RFC is meant for.
> >> 
> >> Thanks,  
> >
> >This is because of attestation platform from Jiri isn't yet merged.  
> 
> Right. FYI, I'm not aiming at this release cycle. Will send RFCv3 of my
> stuff next week. Then I would like to get v1/X merged early during
> the next cycle.
> 

Don't mark it RFC.  List the dependency on Jiri's series.
Ideally with the magic format that b4 generates and sashiko copes with.

RFC is not normally used just because something else needs to merge first.
It's a big 'don't read this' sign for busy reviewers!

Given I haven't seen the proposed spec changes Jason mentioned, at very
least any merge would need tags from him to say that any changes are such
that we can do backwards compatibility ok.  Even then I'd be doubtful
if we don't have a few more folk who have seen them joining the discussion.
Obviously a new spec revision that people are happier with would be great.

Jonathan
> 
> >Though spec is currently 1.0-alp-v4, It's ready to merge.
> >
> >Thanks.
> >  
> >>   
> >> > 
> >> > This patch based on arm64/for-next/smccc-bus and attestation branch [1-3].
> >> > 
> >> > To: linux-kernel@vger.kernel.org
> >> > To: linux-arm-kernel@lists.infradead.org
> >> > Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
> >> > Cc: Catalin Marinas <catalin.marinas@arm.com>
> >> > Cc: Suzuki Poulose <suzuki.poulose@arm.com>
> >> > Cc: Steven Price <steven.price@arm.com>
> >> > Cc: Sami Mujawar <sami.mujawar@arm.com>
> >> > Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
> >> > Cc: Jiri Pirko <jiri@resnulli.us>
> >> > Cc: GONG Ruiqi <gongruiqi1@huawei.com>
> >> > Cc: Jason Gunthorpe <jgg@ziepe.ca>
> >> > Cc: Mark Brown <broonie@kernel.org>
> >> > 
> >> > Link: [0] https://support.arm.com/documentation/den0149/latest
> >> > Link: [1] https://github.com/jpirko/linux_mlxsw/tree/wip_attestation_all_2
> >> > Link: [2] https://lore.kernel.org/all/20261113155515.2510194-1-jiri@resnulli.us/
> >> > Link: [3] https://lore.kernel.org/all/20261113160838.2512652-1-jiri@resnulli.us/
> >> > ---
> >> > Changes in RFCv2:
> >> > - rebase on the attestation infrastructure.
> >> > - librarise arm_firme.c from firme driver.
> >> > - add firme attestation provider.
> >> > - Link to RFCv1: https://lore.kernel.org/r/20261019-firme_interface-v1-0-27895c9cebaa@arm.com
> >> > 
> >> > ---
> >> > Yeoreum Yun (6):
> >> >       firmware: arm-smccc: introduce match function
> >> >       firmware: arm_firme: introduce arm_firme
> >> >       Documentation/ctlv: introduce ctlv-attestation-firme family
> >> >       ctlv: add auto-generated files for ctlv-attestation-firme
> >> >       attestation: providers: introduce FIRME attestation provider
> >> >       selftest: attestation: add firme_attestation_test selftest
> >> > 
> >> >  Documentation/ctlv/abi/ctlv-attestation-firme.yaml |   19 +
> >> >  Documentation/ctlv/abi/families.registry.yaml      |    1 +
> >> >  Documentation/ctlv/families.yaml                   |    1 +
> >> >  Documentation/ctlv/generated-files.yaml            |   11 +
> >> >  .../ctlv/specs/ctlv-attestation-firme.yaml         |   20 +
> >> >  drivers/attestation/Kconfig                        |    9 +
> >> >  drivers/attestation/Makefile                       |    5 +
> >> >  .../generated/ctlv_attestation_firme_gen.c         |   64 +
> >> >  .../generated/ctlv_attestation_firme_gen.h         |   40 +
> >> >  drivers/attestation/providers/firme.c              |  292 ++++
> >> >  drivers/firmware/Kconfig                           |   36 +
> >> >  drivers/firmware/Makefile                          |    1 +
> >> >  drivers/firmware/arm_firme.c                       |  275 ++++
> >> >  drivers/firmware/smccc/bus.c                       |   24 +-
> >> >  drivers/firmware/smccc/smccc.c                     |    3 +-
> >> >  include/linux/arm-smccc-bus.h                      |    5 +-
> >> >  include/linux/arm-smccc.h                          |    1 +
> >> >  include/linux/arm_firme.h                          |  261 ++++
> >> >  include/uapi/ctlv/ctlv_attestation_firme_gen.h     |   34 +
> >> >  include/uapi/ctlv/ctlv_families_gen.h              |    1 +
> >> >  tools/testing/selftests/attestation/.gitignore     |    1 +
> >> >  tools/testing/selftests/attestation/Makefile       |   10 +-
> >> >  .../attestation/ctlv_attestation_firme_user_gen.c  | 1547 ++++++++++++++++++++
> >> >  .../attestation/ctlv_attestation_firme_user_gen.h  |   47 +
> >> >  .../selftests/attestation/firme_attestation_test.c |  232 +++
> >> >  25 files changed, 2928 insertions(+), 12 deletions(-)
> >> > ---
> >> > base-commit: 7ff5e548abbc2312431d4eea9ad283347963a6e2
> >> > change-id: 20260729-firme_interface-75616c45a203
> >> > 
> >> > Best regards,  
> >>   
> >
> >-- 
> >Sincerely,
> >Yeoreum Yun  


