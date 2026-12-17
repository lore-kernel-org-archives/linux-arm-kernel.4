Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0C6606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xn0Z9AZM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ki6PDFyN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gzpOtvlo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=; b=xn0Z9AZMnj2UmH
	bdnXyP/RdDR03n8tYnDN3TSb02UzG/NRBm3stBzkpHOUujcRqCTT5TnfbY3JBoo/KCeg/TpKGVQxZ
	z425krltqLoZJjBodEcG3NWoJj01JBvPll2IkyUyehYYhfdGT51RTvJkGUI4RpuPzADCcZJMEvpLa
	oJECpNRzobYCZJEoQ0GxCxOHk7X06YO35K3jR56DM0C6IGi/onz2ultKpizyiyO1CqAMuvyonCinz
	AVWV2WP6J0dbaKZjiqlS0t0W0HgvNOSk7174yaXuP07kLZyEZgw3ynnb7DRPGhIHP84NBm9H6D9Xh
	KnlyeZLLBO+FLMr1Y0lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe96r-0000000GTYN-2K5n;
	Thu, 17 Dec 2026 10:53:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe96k-0000000GTUV-2koX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:53:15 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoF7W022171
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:53:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=; b=Ki6PDFyNkWF0LLb6
	fD2ugdOsOW9puUdQbZ/nxnd9G5cFOrSLcsHkF+MsbCguCxGwbADZpaKT75zIWOaz
	ko4MFZxov1GMERR4150qkVGZi38fjtVtpVnKPLaKrneY1GEYU7Eh7m65GPraHNJg
	tiANYt0TL9zu5xfqtzvhh3vhvFNempWANozoiLohL/qWm/2NxOw8THy57cZaSjbI
	nG9dhRUkdwAHEfsgrUDp2JPIHRAqQ6/4gtG7nrZzJVuyAyYODLNkqTRSL2CiQGB1
	SONmYX8CKZEiDc/x4r0ymNygrH2gw3vlvUwF7wxVUF4uuVg6XHaXDaZtLRDEscn+
	cwDMmw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s00wv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:53:09 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so1255931cf.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504789; x=1798109589; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=;
        b=gzpOtvloNv5kqFRWADafoRYoDH4mMDorlmC7hp/3Tg3trtuELmAYlo68su5I2uyQL5
         PFGUuKcqGpx23zVQV7g6cAuWMR6FAiIMd5BuxYSsqqCEA+09bC9SjDMrTblGHmoKalmw
         C9TM1aToCM5O599flzUrO6G/+UvFcas3csxTidBRfEr9Yt9l0wjtKxDdPP8JZk+1kVjD
         CFn6PJKZOd8W6R0iIuIIcZh1TbF+AbfpC1bwYCwGJC1pUd80yrvBoWmnPbsP4GqQKE0j
         9YlVHWSrt5xTUYHeN26N0tLYcK9TJGnSKsIns9W3ay3VuyASghzBwriNZbHogN8IQX3Z
         B/nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504789; x=1798109589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anXKbIc2sL3nhj3SwJBld32tS5DrHcec5H7YHf6aJQY=;
        b=LGtUJ4C9q4Iceu1vMJMHcpKAYhJFxlZeTwwsubFjJuGRv6ZF8s2uEUcm//IDobc2tR
         zBRxzLN9RfZvusEgDKGSXNF9P4VlQan94kTbUz8/+SZFB95pZzenIo30OWq94C10LTeQ
         S6ScodPWOZTPtEBg5/eHXTTAVL69cG3EEbtquCnHg9J+6ROtSE9gz5I1ntJNEY+ms2OO
         NCk0B3TNTVrbEhCUSwQ43qAawhh8fNDXPcOijwfZY9NWQ21KLZDTakqvvYYXUJrMFdxg
         adDy1GUJynbArUAC5NOBiqoxBZA0cmFS9exaxc0ia7tjXNKHKr2vksgcEj8Xwm08GrQg
         xkLQ==
X-Forwarded-Encrypted: i=1; AL+hErG1BSYZsJJBOv9r1ESguMiklHGIjH205xNTOPX8Ll0ny2YS9u2V5XMXsXoezSHGFu0zZhgOLMuvmL66YwLYFIRc@lists.infradead.org
X-Gm-Message-State: AB4q+uGdJrZ1An3Zjk9CsFJZaGxOZkNkhd6v+AysWxwPEGU8VusR7X9u
	sjft8xqu1GeeUul5LvLgwaBrtthrZ+MIQzvjg55aj7ITpvdWYnZSRDQn90rgT+ZQzFBBhHoehAj
	jO7gB3kkRYq1aMoWVNvgw0AEwiOMToqEgGu4gJgR52GWrBPq9bltpCuX6gTkiQs9bIqWVQ3KMwR
	KxIg==
X-Gm-Gg: AZFdTZexIKRRkgAMXIspifNA+xEIpWljv0mK6PO1er6hxAZy47NTdpCLdexaztvA/mK
	riuRyxL/49y4Dg5dbvuFeKmHe5NaldVHPEKuzsHlF40EhVf2IeYAhwoxENdId4WhBAuabDrulHS
	hLJ03sMeYyqJUYzekglgWqs1Bc5hr2BQelnzVxjwL83aX7wnPkvoAOy5wKvFOzqDtjHkzc+1de4
	HTaFJJUYrLDfUFelLaNfpPWX1/qDKnMXqNECeMsTiEHoRafJrujM0B1DTN2+ARLAnB9K5clbKYY
	3LwzjzQhG1K5tQ1ouOZw05oA7hG9Nqhqn+sMdZvXQuuqBJkFM3aV/oRKFp8MsCUcdVxTS25APkj
	EOMipqrIGqKM1jRKMeFZtgeZWCQRPfYFh61l6FKebKxa4zFdU7BhAlKfms7TZWcbYXERhQQ+/Fq
	eJL2TkIA==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr27547691cf.0.1797504788796;
        Thu, 17 Dec 2026 02:53:08 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr27547291cf.0.1797504788165;
        Thu, 17 Dec 2026 02:53:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm158341366b.80.2026.12.17.02.53.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:53:07 -0800 (PST)
Message-ID: <8b5d530d-8600-4fa8-a1ed-56c48fd231fc@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:53:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] arm64: SMCCC v1.1 register clobbering on Qualcomm Glymur
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>
Cc: Troels Vognbjerg <hekatombe@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CAPMyOuAcfkwkmUfBui8V52ySTkmC_xFxGWpum7D_c=6c_TtMpQ@mail.gmail.com>
 <ayKphRtVkbZn13tj@J2N7QTR9R3.cambridge.arm.com>
 <864icduley.wl-maz@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <864icduley.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: p-hLlWAiyt1HM0qkdPg0AYfeKA_sEk0f
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23bf15 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=ki0bxtpz4DEw9ZCaJPAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: p-hLlWAiyt1HM0qkdPg0AYfeKA_sEk0f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX1zsdffJwZUjh
 a6PRPgAxtWemRmdGOvvTVyquHLsRBrSvmQzBVGHX5rB+gPxTTUYzRMEy1wQvcaHSfb27t9OEXXK
 ijPsKZBaW7BoyPfx+IMIHe8AYthA2XaVtRTsyG0SXTBOFn8s+ltlIkSZ419JowXk+jn79/IzIgL
 Blx+W0AEpXuHhCC6n0w6XA6Ncc5B5kZEI0J3mpMCRZS4yKMeaZjV8rKc5lymdz2mrYCcpKpLnLw
 rkYtu99R9iMa/oZQdcyGdkLESK8+Jym0Ivb7lRKHOzKgyrnmUTR/SC1horHxPAZMiTkH88GsXQs
 8oqBQJvLdu2QwniklO3kvHsCiJGQN3xRwsgHUGtjwABwkjtaUupuHKiruzrTtmjRupuEuN5tOGS
 ygaq1OGEEKXRMSNbE9i5totstTE2JPGrmOV/4UBiYUq5i21Kx3JFGUH8LBSu9FKbFClrCzsz5hM
 WKUOssTzciuf5p0l8hQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXzt1aYYeTHYnq
 s035LrrNq33j3OnNfx27wM0wE8Yp1Zu4FV0UKDIvsH5byU00xTlB0bRyc3a2hbKBznNxX7WTX9x
 9Q9C+Q34xWrtYFlRhVEt1mt+S6XtHkQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_025310_827423_49DFAD5B 
X-CRM114-Status: GOOD (  20.63  )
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

On 12/16/26 7:31 PM, Marc Zyngier wrote:
> On Wed, 16 Dec 2026 15:08:53 +0000,
> Mark Rutland <mark.rutland@arm.com> wrote:
>>
>> On Sun, Dec 13, 2026 at 12:55:32PM +0100, Troels Vognbjerg wrote:
>>> Hi,
>>
>> Hi,
>>
>>> While testing a KASAN-enabled kernel on ASUS Zenbook A14 (UX3407NA,
>>> Qualcomm Glymur, BIOS 316), I encountered an early boot panic in
>>> arm_smccc_hypervisor_has_uuid().
>>> As far as I can tell this is caused by Glymur firmware clobbering the
>>> x4 register during the SMC call.
>>> Changing arm_smccc_hypervisor_has_uuid to explicitly declare x4–x17
>>> as potentially clobbered by the SMC call made the kernel bootable again.
>>> However the system still struggles with odd lockups and spontaneous resets
>>> that I haven't been able to pin down the reason for.
>>>
>>> The panic message:
>>> [    0.000000] KernelAddressSanitizer initialized (generic)
>>> [    0.000000] psci: probing for conduit method from DT.
>>> [    0.000000] psci: PSCIv1.1 detected in firmware.
>>> [    0.000000] psci: Using standard PSCI v0.2 function IDs
>>> [    0.000000] psci: MIGRATE_INFO_TYPE not supported.
>>> [    0.000000] psci: SMC Calling Convention v1.1
>>
>> Given FW rports it implements SMCCCv1.1, this is a clear FW bug, and
>> presumably it might be clobbering registers across other SMCCC calls.
>>
>> From SMCCCv1.1 onwards, registers r4 to r17 must be preserved unless
>> they contain results. The SMCCC spec is pretty clear about that. See
>> section 2.6 ("SMC32/HVC32 argument passing"), and section 2.7
>> ("SMC64/HVC64 argument pass") in DEN0028:
>>
>>   https://support.arm.com/documentation/den0028/hb/
>>
>> Is there any way to report this bug to Qualcomm?
> 
> The Cc list has at 3 QC employees...
> 
> FWIW, the QN10 (same SoC, same manufacturer) seems to suffer from
> something similar, as enabling KASAN results in a non-booting machine
> (I don't have a serial console on this box, unfortunately, so no way
> to capture a ).
> 
> Also, given that this stuff relies on firmware interfaces for power
> management, random clobbering of registers is likely to be fatal.

I tried getting some eyes on this. Let's see.

Konrad

