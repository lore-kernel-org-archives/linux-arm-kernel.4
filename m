Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C14606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 05:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sFaPNv/G;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlaqC5NA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B/fX7QZ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B64aMkX1W3MLCDfpwoBhqh3DNT4suq5xvnlOCkXZPG4=; b=sFaPNv/GGuckGk
	f3f19uNQKlUg7RbGp8gf8SwpVNkmCgf8SwL1k+SVtmeALyZu6KYVMzt3t5u6t7E4Lfmi22Ry+dwd7
	4YUi4yHTV2Da4oN1eRMy8PQwv+goZp+nqU4+fTcb+iCakewfphBUxrmet/cfV6boIsEFNQTPUbASp
	9oTDyNXojkhFXeceTYkrdRXCCv0Hwy1eQDPubi9MOXxUsJywtAjDc5hRAmtYNu4Nfq8/RwCj+4DR8
	ANxgr/y9Ku2x242dTbO4H0T1lJYMzdhk/G7w6ybJ6fGl+8ILL0OtAXvogGuBnJr8R2AuCF0WXPfuP
	s+CBng/YIij4Dm+IqHfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyRo-00000006FIy-0fdG;
	Mon, 14 Dec 2026 05:18:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyRl-00000006FIZ-0vE9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 05:18:02 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fEeN967924
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:18:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B64aMkX1W3MLCDfpwoBhqh3DNT4suq5xvnlOCkXZPG4=; b=DlaqC5NA6ULNhTkT
	DBWr5gm6s14lLV3IjWcZev0WyUqN3SqK3P14V/BraWXihs8e0+FKFBERmp5WI4cN
	bmRqphQKutO+SVBXluJXEayKnoNYaHv7Hg2tPK/fh9fT75aArbIfOAInymcsSWzK
	wfS6mvGwnJv9/AQmM6aGUpI7tS6Yxe7STDFYfMGnTn+h1C2FbWrlnznaj1+nlce4
	eXde1+DdcWKNUH69mUlMR4ef6Wb1Kxw5+XK/FBf7TNXP0TOpGudnhe+xDkjuxdiO
	HTVbIigjxbHacN7ie3A7YbMagd+hegKppovUVChNsLbJgE7fCTytMky/ROTvAa5T
	eD5p2Q==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvceyc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:17:59 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd97f89731so1325215a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 21:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797225479; x=1797830279; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B64aMkX1W3MLCDfpwoBhqh3DNT4suq5xvnlOCkXZPG4=;
        b=B/fX7QZ38C4kms6ERI4CcnT9dX5zOmgwdNZGWhK8ww5u2lEhi54I1EyOeEbLd/Fsst
         mdz3p/fVornOX8rYvWER1RP+wNgv8Zqn4pNErPC0NWIYH029iKbFpd1Ws2+VKUU93iDe
         qZUsjlN5zjnmoiUVwMAUPI5N5ewXGFudqoogmk1K9zMi0YXaZdlB3aRl2p1gYWkYSG4f
         sLH0V3dnVhqnDKXikiytqF6pk7bISIudBanw9OrrpPOifxfUHkCM5jsVHsthSUp6dSIw
         ev6ocddEtubaZ3ggu+uA4CWwgsJE947lRf5s8NBIdrUAhzos4luaFav24aE9LPespWTb
         u6Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225479; x=1797830279;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B64aMkX1W3MLCDfpwoBhqh3DNT4suq5xvnlOCkXZPG4=;
        b=EpGFdq+Qs3enltIbNr0oL0olswAszsuxJ/czwM/M5oecvtrMvvc+J3cfAV3DqzUgQd
         Wd8G5lBhkJHYuGRo9N8bDQLxbRYOXroCWoMvEsUdAVLQNkOLINKMzS18kAMU5OuEMZd1
         6XPnQ1mxGRaFy6XiU5y2rQKVULmogVbUre8tg5kYz2hEM2gjmnKtmtFDxrMXYUsKdF9a
         iUoxKbn0mDbqzv3iTaG67rvJXGaKelhbxqlm42ZGR9wVnBXpUymiAhaXxULP0NcWLJ1Y
         kgAlR1IqnXJX0iCbDPoutzlVeYC11SKMwgiWxCu6MusezqTE1+OZ19BkuqTO5nyJBYhK
         0ENA==
X-Forwarded-Encrypted: i=1; AL+hErFaz1C/wx8kClYqYnyoEFJzm9msy+WRQ0ViUFSPC72ZizoPpJ6VvIATT3d9M5l+xRw2vHCbOp1oo2R++5r1xC2y@lists.infradead.org
X-Gm-Message-State: AB4q+uHf55EfDLEpjJLIhTk+agAXMPh5AKBov7cs1uoOU5ZUyeso24TX
	WANg3CMBm7U9damE7wY1DLgzAeXEOMNCxQ4Sy53L9q79U4BgRJ5qOozcVJvpND0xjaliuO4KNhq
	PC7ezp7anDTqfcCGAK+To747CaiN40KlHhWoNJabAukHc9aQz9GBcXZ0ktU9wBr5HXNKcExSi/m
	1Itg==
X-Gm-Gg: AZFdTZdrooHTPbBpAJj4HffYBdDiU2rbvdOB+fv9WCkzv5vb2GHxbQflwHVi4eB+Jrn
	e7sEriYoJc5MxyWFaoPNHToRxTolPMxljq2YVq2n8MjciBkguc4Qr1NH5VGTeqnXKX+Ozm0xDeN
	INPwFqQ1aXecVbTmAVifxdwmQUQYQRi8+hKAL+KaS7goaXWtoDamxS0Uls2dlT/oO/c2FOKpSVf
	rDW9OLtqES0+GJhm0jrEapAWL3eCK1HRRYyItUgtYwuW623+GeVwdgFlWwH5NW67XcZEqvJLBNv
	yySQrvaRShU8zMxUKGMJJJepEdqP1clsMrZgWQjb+B8bY0SwEyX47+iiTB3XKH5nch/21ookRNa
	nBCsZT+Yc3aFerSoCFISnoJjJ6bGUiuwfCYVeKGgklhikr7xg9AmpAvOr6h0SX/5UZ0P2sfsi9u
	lfj4o=
X-Received: by 2002:a17:903:37cc:b0:2f0:48d4:f2e0 with SMTP id d9443c01a7336-2f49a93b6femr37896105ad.40.1797225478789;
        Sun, 13 Dec 2026 21:17:58 -0800 (PST)
X-Received: by 2002:a17:903:37cc:b0:2f0:48d4:f2e0 with SMTP id d9443c01a7336-2f49a93b6femr37895855ad.40.1797225478313;
        Sun, 13 Dec 2026 21:17:58 -0800 (PST)
Received: from [192.168.0.115] ([49.207.208.213])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d614ebsm30904785ad.5.2026.12.13.21.17.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:17:58 -0800 (PST)
Message-ID: <42fa7ddd-8e5c-4669-8747-02c596d2e4df@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:47:53 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] arm64: Add Qualcomm Oryon-104 to BBML3 allowlist
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
        Mark Rutland <mark.rutland@arm.com>
Cc: kernel-team@android.com, Gavin Shan <gshan@redhat.com>,
        Linu Cherian <linu.cherian@arm.com>,
        Anshuman Khandual <anshuman.khandual@arm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com
References: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
 <179717882111.1323724.13345929717068403775.b4-ty@kernel.org>
Content-Language: en-US
From: Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
In-Reply-To: <179717882111.1323724.13345929717068403775.b4-ty@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfXyiIiodzVHtu9
 T4eK45pQvVLjkIotb5HrR5sFsRs8yeSCUkjfEcHRd+MBcawe3ZQZ/vdjOov7Y3aJftB/nx8Zb7f
 TTSOIXo7YctUhFRqS+5TjlIUApw+Pwc=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1f7c07 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=PGTNQdCSINhP00+Y77g0jA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=TSx57482dFlDNRLwo1EA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: fciK6PPoq3TEJRQew5QGB-3GosPEN2eH
X-Proofpoint-GUID: fciK6PPoq3TEJRQew5QGB-3GosPEN2eH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfX1RZtaiPdXCHd
 1tr9LHKzoS1cJTZ30b44hQqOupyRrjq4nEgf8qYJAE174QdDl3O0THkiWjFfwU6mmrkE59RK79P
 U52mqruOo8pXuAbwZruzFrcVXN0di/bIcKKD4kAWpvZhg7SiXDAynKfyT+HuHzUCeX+Zn3L3POF
 /FJNgYqEzWviiQTyWSR3Wux3EeAJ+H7Bmv0vFJGQSfexwKTXJVaAsAgAMqF0NCou+FKYaQoIUkc
 sM/v2TMvz+Rh+eb/qSKGWQEjvpR/smBqY8AOsDQt3kIRJzRfXrdAWxJkehUb635eTBUzBSBemLy
 /PTDJbk3XReMS97GgnM01rnp4ptOF68qy7fKr0JysFfYthp6PNaLiKNHQUc7vHl7n+EozsbNYLJ
 0PL5srgKIeyYJ7lw0Oi9Fc1wGrIZ46kS3IgAZPAb3VoR8BWvmYOLLpik/3UUKC2qRmJz3tp3AGQ
 ywrKOAjRoa6iBvofjDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_211801_290474_42883F36 
X-CRM114-Status: GOOD (  11.89  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14/12/2026 01:45, Will Deacon wrote:
> On Wed, 09 Dec 2026 15:30:52 +0530, Nirjhar Roy wrote:
>> Qualcomm Oryon-104 implements BBML3 feature. However, Oryon-104 does not
>> advertise this support through ID_AA64MMFR2_EL1.
>>
>> This series adds the necessary MIDR definitions for Oryon-104 and adds it
>> to the BBML3 allowlist used in the C1000 data center SoC.
>>
>> Nirjhar Roy (2):
>>    arm64: cputype: Add Qualcomm Oryon-104 definitions
>>    arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist
>>
>> [...]
> 
> Applied to arm64 (for-next/cpufeature), thanks!

Thank you.
--NR
> 
> [1/2] arm64: cputype: Add Qualcomm Oryon-104 definitions
>        https://git.kernel.org/arm64/c/6f3e066b9058
> [2/2] arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist
>        https://git.kernel.org/arm64/c/55e408b64cb4
> 
> Cheers,


