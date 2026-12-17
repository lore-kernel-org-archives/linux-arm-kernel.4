Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB95606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=af8MQGJu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PuTHA2ba;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y9TrYmD6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=; b=af8MQGJuIoHLMq
	qatMvQK/rbaw/D0a6r1WUBVtdn7GEAeYf3rsP6jMZqTtOd2eXWJ9vEiDk1STWI/TxspxtVkxrfzp8
	zfqN7ERDvwTwtQvANdeEJqn2bcV4QBlpiEIle2kXRXVGLLQF3vWuLzamrUEtiPkw1mxIMMITtK/bX
	yHGBHJLdBvVjZ9qSbx1h+oW/nf0TKSs2qUNi3KtzXePEggBw6+8EpuNsEFqqzCFWvdls6vGtP1UnX
	RHZWwLVMEkB733iCJVxDgLlRHStDvyKEtv6z/EA0EZnRNvW8shy4T0XirvADzV+/+HQaUes5LXD3W
	NGVpaVGlRk83nAdT3Cgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe69Y-0000000FzmO-02wB;
	Thu, 17 Dec 2026 07:43:52 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe69V-0000000Fzli-415n
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 07:43:51 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3Uc1996307
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 07:43:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=; b=PuTHA2baPo5Igz/J
	AT6xjZW/J5WL6ycw6uOLc5GMMYH0Ma1QiCfmcIu7anPi9IJV32qpR6OMfDBMmjLz
	zAaR8BYeLqEqksTL/ER13Vw3M0ZqKyEJjnd3StO5McOu9O9h3N0oUb14SXPguPP/
	bEzEo6ZFZZOwFNRcbKWNiwPbYGM00S6RbEPcLMUrdceNTsnvysUVxfjuWewLmTpi
	7zR/tE5qhM+J4tXCUfekfGGHAgCQbUWp7axHGdXy0iRXKy6kLIjY3oW+92GVp54f
	TtqGIT1K7wH91gac51L2lQm349W83hngfKFBVDy98db4zhx0+PpDvwJDBOHTee8z
	vUIlIA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbk53m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 07:43:47 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20fbb4420so5900785ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 23:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797493427; x=1798098227; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=;
        b=Y9TrYmD6zsY1ZMujgv5X5GRBJNYmW5HmLgmLxSFrPjbj7WyAIb+KzNVgwmxcW24tVr
         n5uHDVdzAQnKWRVescZJ8ajMu9TAaPpG+G9jfgqfJeYiF/roRObpz1lt9hL5AptFhOM1
         lPZ7EHRGnliWkItCJzyO103l4fV2lIa8lvkw9Xz1Ft51Jn5ZD0Npdk7VmJbfvv16scMM
         fL0+TnaA8xwJqvk+3Fceq2v5knq0wpuMkswilPfxvtTGgeSzHmjsorALfw0ACPTGpdcG
         6lKDI5K1ZkrpZqM8/2X5PnCJAKGUK/0LJ0boJM/NGUOWvMGNuHUZN3hs6c+6sqI0EgfF
         4YnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493427; x=1798098227;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L8IvO6Su7yh47IUHcd/Pq/g1GFD/XOnbrrm+FkmSTE4=;
        b=BC3laNGjIIDkVdhSax426TThFKnu2NG3RTnAi2fAAbWHVFLiJe5N2rtvh18AR323+N
         c2GK2dNsA77DEIdpLQLsN8jsyklGhqeGdNq6/xdqrJ2zsuqUuSe2Nm1kXYyXq77rwBF3
         H8R/OmBEtBBDkqqfyqgtQFFitnnZbKLBkqYq6Qfh7Z2YLFCU+YL+x0ngJcrTGRj/sYJ6
         uUwuZe6DyQkVgHt0FAGQ5oX2hGCsgkdNKAkfrdRmsI2BpUrb2KKxK4v+OJkyxkI3RcT1
         OT0MZFDrrGStwkAcQnDwtecktxEIcjtn8gf3BqQUB/Prxb9wm98kDsy4rF9H6HFgHXNk
         /uhA==
X-Forwarded-Encrypted: i=1; AL+hErGkDRGWnfEaBIF0DHQJEfUyVByryPEtl4jrRVL6A91C8sOPGsGTmZxx9+oc0j9TwV8xneGU04/lK0Bm4jf+GtUr@lists.infradead.org
X-Gm-Message-State: AB4q+uEBIL1whK6nFiX//E6yysmjfbWd1l3c7SXmAY2DvEw0lBPVQRJa
	OP7iMUA00T/2q0ASF0nX3jj7zsHKbOS+K6aKSzNAqHmag33HtsbSTQH5+2NbeHyj0ekE0Qxfhbc
	yBfhdngRBWlVP3MtgkpaA2/un/7ia/QeaNRR0BKt3kGocwxiaz9uAflC+jxpwD402rVPvHiVaoR
	h8VQ==
X-Gm-Gg: AZFdTZcxG7A29X+BOzNltIwCHHEQSWR7fG9ALlMLtUWK90Wvm69GRr9mfLiDNz3sv0R
	AOI2njNSubz6w0+nIY+Ays+wMNBC0N7EU95nrm/5VrsEBeui5B1mQ+pe8MM7u/zfEHs8C+aSefW
	Vt5mO9TWsdJ1Ab1yQ7AUy/2y3GoYEk/6x5WCj65XmvONqvGgfA31mcDvPi44ezbWfycabFCmwRz
	/Zmx54OVVSFYbSufXegUHG3gqBlxh8/r0ipFgDCNp1/4LB8aYN4GwDlqI/NUcwxEDJS/pGgfnXw
	qeAxhSPiCghkPWMkMKJjsHJVJESTCZTqHX7aNhfw21JLvlohjdFn/MSjrwLW2PmhAAFVa9aTJgu
	KFhS6wnFb6gFHeDtIKqMVBtTWxC1Ith3zW07Bb946BrATyFcjKvCGt8vDe2z9SsXqdnNuF4lJB7
	w34oGYw5Lhf0qbvg==
X-Received: by 2002:a17:903:f84:b0:2e5:41d6:178c with SMTP id d9443c01a7336-2f548eb78f4mr7574945ad.33.1797493426771;
        Wed, 16 Dec 2026 23:43:46 -0800 (PST)
X-Received: by 2002:a17:903:f84:b0:2e5:41d6:178c with SMTP id d9443c01a7336-2f548eb78f4mr7574855ad.33.1797493426285;
        Wed, 16 Dec 2026 23:43:46 -0800 (PST)
Received: from [10.92.182.55] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a5d5f4sm66433205ad.38.2026.12.16.23.43.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:43:45 -0800 (PST)
Message-ID: <95835b6a-1445-4b94-a6c9-622d80bcdaf9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:13:41 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
 <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
 <20261208-premium-faithful-dog-13ecbb@sudeepholla>
 <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
 <db016d2b-dc77-4a73-b6e4-7f1901da1864@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <db016d2b-dc77-4a73-b6e4-7f1901da1864@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: v0dH9xj5KM1u_CcSZyaMkyrSuhWbbz2q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX+d6L8qSAlrq1
 m8kHGlHsBs9+Tr2g+5+HnQduJI06zYSwEphlsPdr+cHRKPbpgvGlNKvXip5P0+9NV967FdomUwJ
 JdsiN2HAJ2/UzVNLf1/GkD1aN4HkmGY=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b2392b3 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=lxDU_4yk_78MxKKUz0cA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: v0dH9xj5KM1u_CcSZyaMkyrSuhWbbz2q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMCBTYWx0ZWRfX9Ydq7aalwKYm
 s3r/azMqIPLqCsCv52onho/cJxVvybrGXTqXN+dswMwz+tOzweqTt3C2N4Va2X2E08R64pZlKMY
 Ng9sTyziSIYhzy8QQ0630G6J61Huy+YRp33dnBkNLmzSUpiQxBYDzXxnvtzr3NQuS6/Xto9qbuI
 ulvnCHtRxyaf6EsPbSXbBtggsMKGZbyIKKQcBD5EJZJ4H8J5s9XgchYUX+iO78FtP06TH+/7w2W
 68JKCiBM26PU+FvmnvBYJkVXt/xtm/J5iUXMarle1MBYbEKKh5/y1vQXR3yYAeflfd8c6JRCutW
 ZLrdxrkmJG5be/s0kWwRjjRVCNsu+OiXMOOfELl/lrDh+owglMJkFxQtyE62DcrJ8VhLMz8J4SH
 KQcjmsGKybkAhdV4kmj1WoTpY7S8KZZtlHS6i/IscTPOt7koadhpQTyKiPayIbRHsxLgUdIEEil
 V1PcgjhPYhYmYaO1Jbw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_234350_129244_40A88984 
X-CRM114-Status: GOOD (  21.22  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>> I would like to reinitiate this discussion on supporting FFA
>>>> notification atleast on the Qualcomm platforms where this feature is
>>>> prerequisite for multiple upcoming features like qcomtee doorbell etc.
>>>>
>>>>>
>>>>> I haven't looked at this in any detail, but these are the additional
>>>>> issues someone needs to address:
>>>>>
>>>>> - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
>>>>>   brave new world, so FFA needs to find new ways to signal interrupts.
>>>>
>>>> There are atleast few Qualcomm platforms which are implementing GIC v3.
>>>>
>>>>>
>>>>> - FFA doesn't necessarily live in secure world, and could be
>>>>>   implemented by a hypervisor. In the context of a single security
>>>>>   domain machine (that's what a VM is), the guest *owns* all SGIs. So
>>>>>   there is absolutely nothing to donate, and this doesn't work. FFA
>>>>>   also needs fixing here.
>>>>>
>>>>> - All of the above should work with the other firmware description
>>>>>   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
>>>>>   on these machines? If not, it should be made explicit.
>>>>>
>>>>> Overall, it only indicates that FFA should behave as a device, and
>>>>> use interrupts that are valid for a device.
>>>> Any recommendation to proceed?
>>>> I am willing to pursue this effort further.
>>>>
>>>
>>> I did post GICv3 DT part[1] and ACPI needs to be addressed as well which is
>>> in progress.
>>>
>>
>> Sorry, my bad I pointed back to the same thread, I assumed it was much older
>> thread.
>>
> 
> Thanks for following up. As there was no communication on this series so
> I thought the thread became abandoned ;)
> It's better if you can continue.
> 
> For the series, seems Marc argument is to have generic infra to signal
> interrupt rather than focusing mainly on Gic v3 based SGI donation.
> 
> Instead of SGI donation, a target with a reserved interrupt number(be
> SGI or PPI) be read by arm-ffa driver and can do
> platform_get_irq_optional + devm_request_irq?
> 
> This makes more generic across Gic v5 and Gic v3 both?
> Or do you have other plans in mind?
> 

Sudeep, do you have more suggestions here?

-- 
Regards
Kuldeep


