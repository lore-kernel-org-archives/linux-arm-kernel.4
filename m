Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64203606A6B4
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UQVzOqkX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Djij5QND;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esxm3zn6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=; b=UQVzOqkXlU9FMl
	gl+3afJ+GQMgEsQmuje9op1T4Hhp+7JKWKnkkFw/UsaxP5Fag+1+jV2TZ67NpZ0jT5/6x+HcUhuQq
	/tTHCdby0yZuDr832H1TcW0JWj/7yGBHCqAR777LWqTDMpq7kE+o0TsUC1EXBoOhKdB8NkZLPz9Db
	+5DaOx8A23XOvY4RfdNWJx7c7Edcmo4G5Yaqj/7pJrjue0xnsooUcy4cHJriaW8T7ODKt0VOZ5hdP
	/rklvkgFFyONulRapcf/F/aVQ1ilgYoXXP/zEDPdYcQQyuGM4EwjOXIFD1lW/cIASdsQbqV235D7+
	3IiMdEQ3VJH87EyliKgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7nW-0000000GEL0-1di6;
	Thu, 17 Dec 2026 09:29:14 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7nT-0000000GEJC-0XWp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:29:13 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c32n1996310
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 09:29:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=; b=Djij5QNDMK/DwJEY
	BozR9F1XHKmNIrFBNn1sSLZyjkYWTM+hb+9Z7pKXN+2dI28yaX4fdoUjr77gyevZ
	/tzRByy4HOhdaTUlA4cBpJ89jhaV7u9j4xgUCd+Gruhp6Qm/LV8mwvQarjdda0Qo
	YHbF/ucfKlP3pg+0CuLDVf768Rs2w86wuCnDDWxoQQ8LNuZ2P0a6QJC7Q5f/Ws0I
	vT6eysl70PadRAip08Tf1fb3SvQawqxTQh+Fl7+W+nzmm8eT2SIOCP+JvjPdXQt4
	T+0xmG32tjiyFUJM8lfgN1u7zrdiBBC3G0YUI2/4BtK0a3/j1kWq4tJCGG+7UUfA
	X3vYsQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbkhuv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 09:29:09 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f53522770cso5195105ad.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499748; x=1798104548; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
        b=esxm3zn6aWtlE5ey3qXDVHI1IiFnOFHWV5d9Ay+fIeb+W8tXSLG/X+i5O4fRwLTiP6
         pUglaItjnNwejxvei4Fp7rpt9WeSqXXctn8emx3598QbIwzGTmLOfSzwtTjzQWJ5o3WA
         SyC1V6sl3lRD/HqKI4IN4ohBg9rtqY0w2W3Vs5cMDD9DOkGc9cdBG0sVmobffY7tJjxB
         6hOBUlPvzL9ML1Flv9BqtGXC9MbJ+nKLAlTZOhsNNddwFLI5/vJuF/vQ1zYXA8h0XAZu
         16nZuMTCN6zEw0ZNr4i9G5owceRgGVdeOQlNW7f2KxFd4822dHxwYFYzVSVUKMb+YmQk
         DbBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499748; x=1798104548;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3KLxzPf4NjrbU0JHKRHgR60jZVa7dmePgh7P9BBNIcs=;
        b=DnRSblfB6nuv1nbRTE72uyoHk63Q+b17d+eU2XJQ6iWAc8M1g4sycnAtO1f6SZ0Dfw
         PEPBGOdk40/H3ipUcl7PQLnTAFPUoX1Gxoz36aTuyCaUfYFg5I4BRVUMcKFDoUNnVhuy
         JPjG+MLpW3IbBYtPTWlNfobbx/paXEDt1BDzmFvtWo12tdg5PDbzvuT2426Ser0onaC9
         cyzbWIGOkbXiy2urmRO1VjLiazUYOufcfvFCpdAnORIgNHhgHQwtj4iQW3/l+NHvEobU
         HC1s1XimGqJqdWV4zIBRxBd6kktkE5niW6OWGhqhbqeBkfFMum7ygf9AY+Rkrt/ImGDa
         IuAA==
X-Forwarded-Encrypted: i=1; AL+hErGLn2XJisyLJngBFPus43a2WCTiZwXK3uoTsK3p4uRC+PpGy+eXZOAE6quQd1Pvee9mQRDmv1UdK4/9YJrucJkF@lists.infradead.org
X-Gm-Message-State: AB4q+uECg13F6+4Z6h7YdbGtscKiXEu6GPo5WK1+c5ifS7SHzLqFlmAd
	9Ge6GD/Q+IAxrQTtKwJzKX36mFVinCXNrtKZOudu/juhj4pqxHUCxOlqJz/NmrE2yMoJbEKyIPG
	vnZ8nhGrtOJCdPbn/KJaX5QeNj2LvrkSi0ttyEPEBvyfTVVoAYA76VRcYBtFvAVJ/kHxlfO4xgS
	ea6Q==
X-Gm-Gg: AZFdTZfXEkXwmNPJGm93ZlDfKvhanRIdEUbmabyRTDaFDZ5yC3UInVfIA2QNwe0D2ld
	NhA8PfMWVtyl0qzDRU9Di7FaRInf75FGcZhObQdWO9Yx5uYZyMEUF0gG3kr8OWAWhYyOdbLQu3H
	i/KeayTENfMYtBVzq2rmHp+sCCIjD4Yr5EpICY+3NzgeUKcHBdYzkFMfUxUwcchOifuHJxrkwPs
	hLrLwzUxVrQrDzabo/hM0fkA8W1IFmYm73VNoFSzOBaciJSaZWHv8MvvnAI7xriSswlwrmMJGBB
	Eu4GCsUYNRhL2uXb6e6nOpJbZzGlqpuqJIOR+jiA9NLuKvdAe6ObNzwhHfjFGEywaetGcPpOt4G
	YCua41lU9kirqPUV3Qb1vsMjWLEFREudG98fKzdUHIod965zQQ5miGzH+0NmgXE3O3Tl2FXFlcq
	y4HIEqxBGxV7NJ/AIWP+U85Rd1mD8SBR3wkoY=
X-Received: by 2002:a17:902:e80b:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f5488e2075mr13739375ad.4.1797499748108;
        Thu, 17 Dec 2026 01:29:08 -0800 (PST)
X-Received: by 2002:a17:902:e80b:b0:2ed:fdb:b37a with SMTP id d9443c01a7336-2f5488e2075mr13739055ad.4.1797499747566;
        Thu, 17 Dec 2026 01:29:07 -0800 (PST)
Received: from [10.133.33.120] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2928esm68842535ad.12.2026.12.17.01.29.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:29:07 -0800 (PST)
Message-ID: <fcb9bc58-e7c3-4221-85d8-7fa5d58b6868@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:29:00 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: "ping.li" <leeonion.muyu@gmail.com>, Ben Horgan <ben.horgan@arm.com>
Cc: James Morse <james.morse@arm.com>,
        Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
 <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com>
 <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com>
 <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
 <20261216121454.1333864-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261216121454.1333864-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: FDobxEAVQjLWWs5ukjmux3qegBsnP5wd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX4cgXID0TmX+N
 tA5dPpIRIuk6vueAiU982xnEcSl7OmtUOYUq4jgz9WFxED0pjCfZWWFkaWY9cstMeTUD9SL6r2n
 Is5pSV+QZyLko1gK2pGgEWKti3BP6/A=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b23ab65 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=_dSDoiK6od0spnLLy_cA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: FDobxEAVQjLWWs5ukjmux3qegBsnP5wd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX/gBLmTKzvSCp
 Zy6nBuq91NOeGfHwy3mRshtcizmnxj3X56MeQahYeMmUSgfKXMUl8GBznf0Zm9JRcE9FMdb8qKV
 nauh4VJzP9/OUSTme/JFpIECoO7IhFauh4miGfzD9o+NHXydj4T3t40UKUQzTayJraTJTHB4mOT
 boWSM6F7P8txv2ygce8jQTOrrVXLQI3AnuMptoUsy0UWWYX42cIBAkNXLcN9W6ctz/BPYFGFFKN
 fuQnv213dLm1sgrJ0rJuiHo8++9g2av5aN4HIwHax+/gvj0J/SQQUBkdbIQTYYZkIpGce6zEDtB
 kX7gMYwS/uuSoiNs5h5HsVmefedSeaiVkHtsnoOEFW44lLMNIkEQKDoQ6WIlcOBR0P/L/2KkwqR
 ZnueSvt5V9w9C8ExLBGaP5gQP+Ya39OLSP4BSZ5QTPbdJBmbb2s0rg/MNK0+wUlpRypC5FP48UP
 6Iu9q6d4FV8cjRYhgNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_012911_309047_F24899A2 
X-CRM114-Status: GOOD (  25.98  )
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



On 12/16/2026 8:14 PM, ping.li wrote:
> From: Ping Li <leeonion.muyu@gmail.com>
> 
> Hi Ben,
> 
> On 16/12/2026 11:26, Ben Horgan wrote:
>> It would be good if there is one. I expect it's still at the
>> experimenting on fpgas stage though. I am not going to impose any
>> extra prerequisites for new DT bindings over what is imposed by the
>> DT maintainers but I was under the impression that fpga wouldn't
>> count as a real user. Please let me know if I've interpreted the
>> situation correctly or not.
> 
> On the board DTS: providing the complete DTS file and merging it into
> the community may be a bit difficult - it needs internal discussion
> and will take some time. That is why I initially shared only the key
> part of the DDR MSC node, which can be made public directly.
> 
> Yes, we are currently at the FPGA stage. We plan to base our
> subsequent production kernel on the 2026 LTS kernel, which is also why
> I am pushing some of the MPAM features our platform needs towards
> master. If some patches are still under discussion when the chip comes
> back, for example the device tree series support, we would have to
> cherry-pick them from the community first for feature completeness.
> But patches that have not entered master cannot have their quality
> fully guaranteed, and that is not what we would like to see.
> 
> Actually, I initially assumed the DDR MSC would be a very common case:
> after all, MPAM was introduced in Armv8.4 (as an optional feature),
> and it is drawn in the MPAM specification's diagrams.
> 

Hi Ben, Ping, Rob

Thanks, Ping, for sharing the DTS excerpt and clarifying that the
testing was done on the FPGA prototype.

Hi Rob, is that enough to support the memory-controller MSC binding,
or should I defer it until a platform DTS can be submitted?


> Thanks,
> Ping

-- 
Thx and BRs,
Yin


