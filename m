Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30629606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4KrHfN1p;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff7keALU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j3WOIVMh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KFYhyHDKZeoNtuW7agu4iAW30WxtUk7xJuPp5KJwtH8=; b=4KrHfN1pTGK4S2khMobGXYRHbX
	NVLQOg2W9oCtkTXpk845GFUXLQ5GxffSMLaKcfo0HIVXDwyctAlzXf8oaMy8BtXTHJaS+56z1yN/n
	OvvD7VIoF9lW1trCr1AdjSEX9oTTI9L5W7wP+tcwju0N5mmKbJg7T5DsN0U8C3VgXpg0eI0Bpmw01
	hQHlrXxLapbJ5XcNNexoSJOUjAf81cO2jsRz4cCoJLk1kgHK3F74OWUbAGh54nn8wdt16izGsE5nY
	pHoVtwKEky3J/C5rLQiw/APIEZaFyrdX4wptlhARKkI40dZD1i0ajdOEx3u+7d1aMybuibSsjNB7l
	TeJ4H7bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xakxb-00000007yoq-2TYs;
	Tue, 08 Dec 2026 02:29:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xakxZ-00000007yo6-1Hta
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:29:42 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDbi41776120
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 02:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFYhyHDKZeoNtuW7agu4iAW30WxtUk7xJuPp5KJwtH8=; b=Ff7keALUsb8auUnp
	GD5Iqj3u5svp2A8Si4LtzXvax4UDw5tFoXdavT3rrjmU5VWzEpo47fo+Ra9xULI/
	s0fMUdS5530NZIfK3vzIfOzNPoAMOFFRYxzgOO7Wzfxrg0uJNd0XFjdVDnQeDyMj
	95fZvYBkJmQpsLw8pDBza9SvdO1YFXD6h4z1+y12Z2XnNdWl9nJTVfiCRLyZ1BvF
	6qS6ekRka7x/dFH5ial/z+zFQEHyG6V8/LMWC2CpwnzaEHT8o4duMXeS2O4OGt9l
	hVmAuK+zdQRDmw/UMlcQvSMwzM4ikNCIL7uu2AEHhx9O5g30saKsDjzRADwPPBoK
	+Oh3gA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm8xgw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 02:29:36 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387504b29bfso11393233eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 18:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796696976; x=1797301776; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KFYhyHDKZeoNtuW7agu4iAW30WxtUk7xJuPp5KJwtH8=;
        b=j3WOIVMhDVexlrALtQJi7++NjRtD7fbSXApkM90fEGMQMXaOPtpHEWHKgekZvFRmTK
         zyzObQkuoENSNeQzFkp5x2PAgLkPykDAn5porb1Q1W4dvxfEqkiqrGb60N8oMnIJg1/b
         qlI1w4xYgtE8RbI8uBAtzA0vVxzrnCBou8V9O3l3lam/fRx8VtvPp32+r17Z+5chF9kb
         2TKk3gIuiT+gq9AAAMrKnbydoJZHdwx2JDKND6/zXESc3Tat15ccU63+x/6tvD/HyAcO
         zaOtcipYBxLPe/h33WVty6KGJ573GjHrlPW1IT/pmYPApth3ye5MtK48mBzDtuf6eo7i
         rIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696976; x=1797301776;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KFYhyHDKZeoNtuW7agu4iAW30WxtUk7xJuPp5KJwtH8=;
        b=i0Bhv7ZH3R/vZctufk7SiqpVJWJXmH+QZIAgrB4Bv/mneOXerLNaRwgwMjYt2mmdwX
         1VSQWm3dWJqfZ8PjdbPdnjaeMTA46H0erKuPXezE96EJtfzWTllvwCNPnDahVRG+nZ++
         PWCUUNHo9xhoqMhr0upZ6gQakmrqcTMMaEUEEIXeG+SeqraNiX5LGLcBvjUDyqYXv4jf
         0N21WvEDwxcdzb5Cy3i6k59Qaau+PLU3QgzacntDPpWEqL4RxGVm/Jr0ZZ50DIT+F13r
         vAgJI1h4gcjDaLVMpNjniwqobe21NetYH5fLGgKQb+uKM67xkjO0PrShylo+wLOaz/aj
         hiOQ==
X-Gm-Message-State: AB4q+uGyoDKiVfkb/p/H1yxLl0Z8qROfNVG+wTGMfPt/+/WybgbzUICP
	LZXkYe6mBhm+XN5uJ6JCCBGzxVh6J9m7RBxgonue6p08TwEeHt5/MSlR9JqcIMUvp+fccoWnEJL
	lT36AeCUEkkXe1kmDRJozJTvppj7B4iprFOjihHmoCEQ7KXNYAYDs174upCouSAqLAG721iI8bS
	o/wg==
X-Gm-Gg: AZFdTZeWSx/XC34xqzCO92/0NI23ZxH2sk8AvEsnWfB9rTW5XVPvAf4Ld7MyYqWGPhq
	Ak8s4xOMGnXlR215Na0bL5A0vxeKEhRYtk/c36NzJ5Y/PqTFC27SudqpNh/St+W1CuHyOgqM27K
	3wojOAZjfXpgmEv7RTA+7BAqd+otyYQsHPqXCulwXyCzXCdy7VGcLp5GLm4GYGL90xQOKlw3oX0
	sVmI9furoRG9NKuE0v21rgUHRguWbnDECb548NinTe1Q+q/cB6L1nTWIcB8XSsijRqxmjDdOH2q
	ju8X58qL1tJNjrkgYgsq09jffu9P2b5y4s6RvYj4BgvvzflbreUZr8O/LhvsLTujs0RBXeN6JXY
	TFeWsswbYt9Ybm7D0nkE1E/iXMF6aqMzK+d94ssIaHEYr9Ny8QXmMwdIzKxnER3AnfF90TbemOz
	fUcmbU366g2OHNlzHAdfZk
X-Received: by 2002:a05:693c:3697:b0:387:3032:8cfe with SMTP id 5a478bee46e88-38752153c3fmr12500601eec.25.1796696975762;
        Mon, 07 Dec 2026 18:29:35 -0800 (PST)
X-Received: by 2002:a05:693c:3697:b0:387:3032:8cfe with SMTP id 5a478bee46e88-38752153c3fmr12500572eec.25.1796696975140;
        Mon, 07 Dec 2026 18:29:35 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm2639352eec.10.2026.12.07.18.29.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:29:34 -0800 (PST)
Date: Mon, 7 Dec 2026 18:29:32 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Linux ARM Kernel <linux-arm-kernel@lists.infradead.org>,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
        Vladimir Murzin <vladimir.murzin@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Jinjie Ruan <ruanjinjie@huawei.com>, Liaochang <liaochang1@huawei.com>,
        Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
        Sathvika Vasireddy <sathvika.vasireddy@oss.qualcomm.com>,
        Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [RFC PATCH v1 1/2] genirq: Add migratable NMI registration mode
Message-ID: <axdrjLX8uj6vdWGg@hu-ashoraj-lv.qualcomm.com>
References: <20261114234946.818072-1-ashok.raj@oss.qualcomm.com>
 <20261114234946.818072-2-ashok.raj@oss.qualcomm.com>
 <87fqw8kaq2.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87fqw8kaq2.ffs@fw13>
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b176b90 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=2PU97CTalwVhAxH6Af8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfX8iSguk0sdyzm
 P3gA9cp3dYW/+1JLRmk3rfHsarqxkc8MGEoSfzvj02L1t16Tqcc0RBEo2Sq3IeB8KbBLP/f/ch4
 udbqNt2x3ZN8HOJssJnvc1xVGHSz+5w=
X-Proofpoint-GUID: mxVwAA7403vyHaWzy5x860iaIR8ULad3
X-Proofpoint-ORIG-GUID: mxVwAA7403vyHaWzy5x860iaIR8ULad3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfX7ENHanmCw9HE
 VIgQQowjIlbrVhyNNPVsW2UCmFXXRJjk2uv5cXT5hhHhxClM+OpDv8bGLEcGSXRVkig2Jhk0fqT
 vKu/9RCSzYiLK1NTFKs8ppun253zFTvbhun3hIymHiEPS8mMV71+b0HG3mCwV8BQ6atnvX/a9BM
 VRNw7F67rsvfW6E8wrcduPktVtKJ6cn44i1aTG4uNxqwODyEC7Da6jj/+UhUZtzEffTELtnb1qj
 32+k05PvrX+uW69q0y+aw9njZXzOtIg3mQoFwCamuvfmxHTeHgBop/csNJXnEUwehikyU7kTzgC
 d9uj6OuQRVMVYArzRbB9GAKk+AqgiaAzNFLxPz0h5gxzkgh26ThAJdwbNX2uSqFHHg9R7MF72cn
 ZTerZHm6HIJYHjfsogouvZ+v4YzfS60TKThJjpBkQEu5HzC8+HhQEEyGkBNuyUY6vR0H1Gxe7zx
 hVqh5Zu2xzKdHRdKahg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080009
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_182941_371514_4CDBEC65 
X-CRM114-Status: GOOD (  43.94  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:05:41PM +0100, Thomas Gleixner wrote:
> On Sat, Nov 14 2026 at 15:49, Ashok Raj wrote:
> > diff --git a/include/linux/interrupt.h b/include/linux/interrupt.h
> > index ee2dd5349697..58c917ce7655 100644
> > --- a/include/linux/interrupt.h
> > +++ b/include/linux/interrupt.h
> > @@ -46,6 +46,7 @@
> >   * IRQF_TIMER - Flag to mark this interrupt as timer interrupt
> >   * IRQF_PERCPU - Interrupt is per cpu
> >   * IRQF_NOBALANCING - Flag to exclude this interrupt from irq balancing
> > + * IRQF_NMI_MIGRATABLE - NMI source can be migrated during CPU hotplug
> 
> What has this to do with CPU hotplug. If affinity can be set for an NMI,
> then obviously hotplug can migrate it. So restricting this to hotplug
> migration makes no sense at all. All of this is a big misnomer.

My explanation was as clear as mud. Apologies.

Current implementation of request_nmi() worked only for per-cpu NMI's.

There are platform sources that can also generate NMI, and this was an
attempt to make that path available. Nothing connected to hotplug, I
mentioned since that's how I noticed the issue. I also see your guidance
below, I'll try to think through this again with those inputs. 

> 
> >   * IRQF_IRQPOLL - Interrupt is used for polling (only the interrupt that is
> >   *                registered first in a shared interrupt is considered for
> >   *                performance reasons)
> > @@ -86,6 +87,7 @@
> >  #define IRQF_NO_AUTOEN		0x00080000
> >  #define IRQF_NO_DEBUG		0x00100000
> >  #define IRQF_COND_ONESHOT	0x00200000
> > +#define IRQF_NMI_MIGRATABLE	0x00400000
> >  
> >  #define IRQF_TIMER		(__IRQF_TIMER | IRQF_NO_SUSPEND | IRQF_NO_THREAD)
> >  
> > diff --git a/kernel/irq/irq_test.c b/kernel/irq/irq_test.c
> 
> Please don't mix functional code changes and tests. They need to be seperate.

Yes, certainly. I got that same feedback from Mark. 

> 
> > +#ifdef CONFIG_SMP
> > +static bool irq_is_migratable_nmi(struct irq_desc *desc)
> > +{
> > +	return irq_is_nmi(desc) && desc->action &&
> > +	       (desc->action->flags & IRQF_NMI_MIGRATABLE) &&
> > +	       desc->irq_data.chip->irq_set_affinity;
> > +}
> > +#endif
> 
> Just distinguishing this via the existance of the set_affinity() callback is
> as wrong as it gets. The underlying chip has to indicate that it can
> support affinity changes of NMIs. The chip can have the SUPPORTS_NMI
> flag set and provide a set_affinity() callback but relies on the core code
> to prevent invoking it. You cannot assume that this just works because
> it did not explode in your face right away.

More landmines than I knew, I'll check the paths again as you suggest.

> 
> > @@ -2299,7 +2312,9 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
> >  	if (irqflags & (IRQF_SHARED | IRQF_COND_SUSPEND | IRQF_IRQPOLL))
> >  		return -EINVAL;
> >  
> > -	if (!(irqflags & IRQF_PERCPU))
> > +	/* Exactly one NMI topology must be specified. */
> > +	if (!!(irqflags & IRQF_PERCPU) ==
> > +	    !!(irqflags & IRQF_NMI_MIGRATABLE))
> >  		return -EINVAL;
> >  	if (!handler)
> > @@ -2311,7 +2326,11 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
> >  	    !(irqflags & IRQF_NO_AUTOEN)) ||
> >  	    !irq_settings_can_request(desc) ||
> >  	    WARN_ON(irq_settings_is_per_cpu_devid(desc)) ||
> > -	    !irq_supports_nmi(desc))
> > +	    !irq_supports_nmi(desc) ||
> > +	    ((irqflags & IRQF_NMI_MIGRATABLE) &&
> > +	     (irqd_is_per_cpu(&desc->irq_data) ||
> > +	      irq_settings_is_per_cpu(desc) ||
> > +	      !desc->irq_data.chip->irq_set_affinity)))
> >  		return -EINVAL;
> 
> Bah. This really needs to be seperated so that it's entirely clear what
> this is about.
> 
> request_nmi() want's to be renamed to request_percpu_nmi() and then
> request_nmi() can be used for these magic mushroom NMIs.

It's been a while since i heard colorful terms ... mushroom NMI's :-) 

Agreed!

> 
> That also requires to have a dedicated flow handler function. Just
> because the GIC happens to work for you does not mean it's actually
> bullet proof given the amount of broken GIC implementations out
> there. Aside of that this just opens a door for other architectures to
> provide "NMI" support that way.
> 
> The flow handler must provide some basic re-entrancy protection which
> prevents that the thing is executed on two CPUs in parallel. If that's
> detected it needs to warn and ignore the NMI. That might result in the
> originating device becoming stale due to a non-handled NMI, but that's
> better than dying from silent data corruption in a non-debuggable way.

The re-entrancy protection is to ensure that while the NMI handler is
already executing on one CPU, and after migration that it could launch
itself on another CPU in in parallel?

Yes, Need to consider other architectures and how they guarantee this. I
was sort of relying on what I read from the GIC arch manuals. I'm not
sure if there is a situation of non-handled NMI as you call out here.

(but this doesn't apply across different architectures, bit naive on my
part)

I'm probably not accurate, Maybe Marc could help demystify this for me.

I always say I'm like a blind man feeling an elephant :-). 
Thanks for being patient and helping me understand the issue better.

This is my understanding so far.

- The SPI’s Active state is maintained by the Distributor, not independently
  for each target CPU.
- CPU A also has CPU-interface active-priority state.
- Writing GICD_IROUTER changes routing; it does not create another instance
  of the SPI or clear its Active state.

So the sequence is:

CPU A acknowledges SPI X       → X becomes Active
Routing changes from A to B    → X remains Active
X becomes/remains pending      → X is Active and pending
                                 No signalling to CPU B
CPU A deactivates X            → X becomes Pending
                                 Now eligible for delivery to CPU B

But a deferred handler from A and B can overlap, that might be an issue.

-- 
/ashok.raj
ashok.raj@oss.qualcomm.com
Qualcomm Inc

