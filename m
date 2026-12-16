Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2EB606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zKxPR4lz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJNVyBIQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZrxF7D0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=; b=zKxPR4lz8+h92n
	Hncf2fhA4wfyAXOPlKj3TowJhBq04++OXmRSbM6XqmbfZsHmslT+rKHIL1an40iM/HIqMsOG8bsqw
	rE1/1hjqpbkcNo9WImivjUcQk80Bebw54pRislqsDMimejKu7+HMWHz0gvnzyMsozLleNPgpkONsi
	16XnzZz4yaenquTblsjz1/waa4LgOBd1rbE/Ud8mCh7QCHQjgKcBg1IQf3txYjXnH+197jgGPQDX6
	E6wnnKE8DD/CIaki0aSjNTme42aXLKJQ+L0pLMpYPf4Yyc4oArLVYOfTHcIZizZsU23lw0ycYJvjo
	4XEPLSKxIGbbmcSekK6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xde5G-0000000C48H-1I0v;
	Wed, 16 Dec 2026 01:45:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xde5E-0000000C47k-0ozd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:45:33 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b8GM2920990
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:45:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=; b=SJNVyBIQowjJFvbc
	UzzjeMMfi8lucnY28ZzSn4AIgr2BCyzsl6x3Ry+FnpL/A4vBwxE5S3TYJAwIqZTR
	CASsiC6O7IrsRNfKfvyTwFv5vGEdRix3ht13NSuOqpOB1mQF1EJxZ2HhyYMEVs1K
	OhcDhREzNX7Vbg93aRAVC9pONjJnrqUG0QbQ5A5ExCSTkgj9KiCZAckQ1fAQesyf
	rfn7L6PsqNqr+20tjjrDCMFVa+JHLPCQiy6fu4cR3rA3orN8pbZCmafaGb+j0XiJ
	mMLBewrsxwYgMt60g8p9XC3PuCTbzz/+4sE9AlyHlTaDyIsH20jSFuD4GZk4sHQU
	J+78Pg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbpes7c1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:45:30 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso1562751b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 17:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797385529; x=1797990329; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
        b=PZrxF7D0rElXsfoR/Ou/8g6JrnlZ8xkU3h277q/xN+BPM2oy8YEeBIA3zT9W4G4aNJ
         bpgJxENIi+Q8qR5lrO4w0PJ4gdbvoK+7LVmrNUtd25WjAirEwvZDsRjMRRiBgQJqoL/r
         ESZ7JQWdu1UrvI2LfnP6Fw5etX6kOd15Yx+oWTbqSGIhDI8MjJQPV8KwXwEO6w+xkKvS
         VT9EltCtXY0UP1aEFzYn9KqLdWoxcE6PT6giPbRpa/hIhz/NBzIi3WW7TEZz6TzQOz2M
         +SzCJwY8+zlP5v7DV5F0q81PGvS/5PBY7PyX9wD7DhPLgLUSljVileSrhphDrx94oXma
         S9WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385529; x=1797990329;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
        b=MCyWcjsrlYuRtPOH3AvggoctO6ZZCBQX/tpSGhQ41Bf2S2J477+AKnSR8zFGH/SvF8
         56MlIudpFCpW9Zl+ygMftl3DnUkQXqMy+0ET/z6w7T899GUKYCSs2HxrE5toyBBcAUEv
         doNJTy+4ginwIPGiGEz3Bv/NyNHlCgUyuEVGokL4A/VsE4vY0IvUNx0Wbm5OGbGDXBXU
         3lFQVnON0ml2QTauwi7oZhTVLwCaQDubT3dTJrM6cCKsR5B3n82stGCp0ht/H82AvOYD
         MLKOwb2n078oYK0BJtkgN1DIliRpXp5pMiHqvph2nTbSr7rChKWX1IP3CwhUynjA1WJf
         YnFw==
X-Forwarded-Encrypted: i=1; AL+hErG4oKTpE8Fpi68b6ZGG4mdViQ7PQ//DFMLf1kcayBxN8PrYISDho0bbV3o0E1FxefFjzf6BuaV9iz0ajYiODx49@lists.infradead.org
X-Gm-Message-State: AB4q+uFC8Tz2B2wsRnITnMnfP8yLZ14n+JuDHCzFgX+yKJrBxasm7/V7
	cP7C0kk4SOAmuWbjFhOvooGf3k6FnybEoPT+wQ5gJRzWaYFMar6tv6J+/6zNQSBlfKKI74J6LCT
	7ezD/gxqOlnatfgYmv0rwy9J6vYZWvLu6V390GRJ8el1AjcsNi7OetQK2bzWsyd4vA2L6aAg5dQ
	wH7w==
X-Gm-Gg: AZFdTZcochzJCC0ODGtxrnYNiH2x4q8ePcXn9s8Hvs6EyGNJf46sPzkkQSPloAE1VEL
	vMiiGrXEV+QZFN1rXNQNM9mDFfjzBTQBTCqUhsu11tMSw+QFuBUtwTyH5FNQZWTwqMe9+b9ewRT
	FkdT7SfczuuiNHVHzevZzyIcA/EcE6JEEqZ8RL7ntQxXb9XULlv9MjB4XdkTk5m4L9xOKRFOTDg
	vGyaHDomZWT7A7Uwy2LkNWdhA41uXXvkxiYJto6Mq9BfuQS+vIcfczP8kBFNYBA7ZMgYWmoD8Yp
	3mJad7M4qn/fx0fcZkSY3JgWt80a5sc2x805YmGoQTnbSzRbOErvKiifoQ/qMY69+tM+iraW3er
	OIt5858AeYH23JDObIDbQzAV3lEf99fdXdSXg+8R6h2mCIYNlKVHk9CLRlRyv9r0JaZTe2J7OOR
	DRRphIhi3HtuDlkXJpaufbg5DV/tr2wX+GbA==
X-Received: by 2002:a05:6a00:a17:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8f0a048eeafmr608696b3a.6.1797385529049;
        Tue, 15 Dec 2026 17:45:29 -0800 (PST)
X-Received: by 2002:a05:6a00:a17:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8f0a048eeafmr608649b3a.6.1797385528430;
        Tue, 15 Dec 2026 17:45:28 -0800 (PST)
Received: from [10.133.33.82] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3411831b3a.22.2026.12.15.17.45.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 17:45:28 -0800 (PST)
Message-ID: <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 09:45:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
        Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B+csQ+tM c=1 sm=1 tr=0 ts=6b21ed3a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=auk_UbF8516wwjIPHRUA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX2F4hmj9UDVV7
 vOVSUXoSkTo/s2u0Ve7PG2kcVvjnAfXCbz2WnMaidSY9GHVcrO0pa+zp8lzYMvvrs7wPznec1ab
 WU/NprXbNMfFn37+IXaf6nYVdhpXeMoUTFl57pAehvgY4bCN7L6Ql19UV+ij17r1L96KjxziC50
 H5zVaR4SRR5L4Pt5GxQAdVE28RTGkNFSZQc1+XO4CMfKB/dekqW3Iuqc8vRy5gMkZex35fLJtJl
 sl/MrZAVofd13hQYsKAaWw9GJ0KTjGO6O2ScNZrIDNEddKpROx8yujyPbTMHvJnxhxXD1oOoaWz
 dVWTlrQ3c14XU/5Z5q2i6XuIJ88UHLh57AfCDO1qcBijjTb/g7Om2cqLiRQsjRd537z57DrWwLZ
 4ZnUT3eX/DqRpkScFLpKHDgmMz08kdtDPdgFNyLa3Mhd6JXedHUijp0rfAzDoDWFPiz41CoiNVi
 KctC62oRIW1CyQpRZ6A==
X-Proofpoint-ORIG-GUID: 1mbdWXSfCtK8jCMbebnmtz_DSJs8x9Ma
X-Proofpoint-GUID: 1mbdWXSfCtK8jCMbebnmtz_DSJs8x9Ma
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX7vnm1cY38zA8
 9Xg1dZX/B1PfNV3Bbdr6sSXchF+f5iykIBoRgmjpHKOJsqoHTO1hanErTsJR/CGZe5CMKvMetPc
 BrykuUJFyDKmGRs3n94HkK45ZphDEtg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_174532_367847_59880C27 
X-CRM114-Status: GOOD (  27.86  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/2026 6:57 PM, Ben Horgan wrote:
> Hi Yin,
> 
> On 14/12/2026 14:55, Yin Li wrote:
>> From: Shanker Donthineni <sdonthineni@nvidia.com>
>>
>> The MPAM DT path only handles cache MSCs. Memory-controller MSCs
>> cannot be probed yet.
>>
>> Add support to discover memory-controller MSCs from the device tree:
>> derive the component id from the NUMA node and create a 'memory' class
>> RIS, and treat a memory parent as accessible from all CPUs.
>>
>> Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
>> [ morse: split out of a bigger patch, added affinity piece ]
>> Signed-off-by: James Morse <james.morse@arm.com>
>> [ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
>>    for component_id and compare against ~0U; drop the arm,mpam-memory
>>    handling (a phandle to an external memory node), unsupported by
>>    arm,mpam-msc.yaml ]
>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>> Tested-by: Ping Li <leeonion.muyu@gmail.com>
>> ---
>>   drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
>>   1 file changed, 29 insertions(+), 15 deletions(-)
>>
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index bc8d45a3a392..51cb7e691e1a 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>   				  u8 ris_idx)
>>   {
>>   	int err = 0;
>> -	u32 level = 0;
>> -	u32 cache_id;
>> +	u32 class_id = 0;
>> +	u32 component_id = 0;
>>   	struct device *dev = &msc->pdev->dev;
>> +	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>   	struct device_node *cache __free(device_node) = NULL;
>>   	struct device_node *parent __free(device_node) = of_get_parent(np);
>>   
>>   	if (of_device_is_compatible(parent, "cache")) {
>>   		cache = of_node_get(parent);
>> +		type = MPAM_CLASS_CACHE;
>> +	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>> +		type = MPAM_CLASS_MEMORY;
>>   	} else {
>> -		/* For now, only caches are supported */
>> -		cache = NULL;
>> -		return err;
>> -	}
>> -
>> -	err = of_property_read_u32(cache, "cache-level", &level);
>> -	if (err) {
>> -		dev_err_once(dev, "Failed to read cache-level\n");
>> +		/*
>> +		 * For now, only caches and memory controllers are
>> +		 * supported.
>> +		 */
>>   		return err;
>>   	}
>>   
>> -	cache_id = cache_of_calculate_id(cache);
>> -	if (cache_id == ~0U) {
>> -		dev_err_once(dev, "Failed to calculate cache-id\n");
>> -		return -ENOENT;
>> +	/* Determine the class and component ids, based on type. */
>> +	if (type == MPAM_CLASS_CACHE) {
>> +		err = of_property_read_u32(cache, "cache-level", &class_id);
>> +		if (err) {
>> +			dev_err_once(dev, "Failed to read cache-level\n");
>> +			return err;
>> +		}
>> +		component_id = cache_of_calculate_id(cache);
>> +		if (component_id == ~0U) {
>> +			dev_err_once(dev, "Failed to calculate cache-id\n");
>> +			return -ENOENT;
>> +		}
>> +	} else if (type == MPAM_CLASS_MEMORY) {
>> +		err = of_node_to_nid(np);
>> +		component_id = (err == NUMA_NO_NODE) ? 0 : err;
>> +		class_id = MPAM_CLASS_ID_DEFAULT;
>>   	}
>>   
>> -	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>> +	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>   }
>>   
>>   static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>   	} else {
>>   		if (of_device_is_compatible(parent, "cache"))
>>   			get_cpumask_from_cache(parent, &msc->accessibility);
>> +		else if (of_device_is_compatible(parent, "memory"))
>> +			cpumask_copy(&msc->accessibility, cpu_possible_mask);
> 
> How does this work? I thought you were allowing the memory MSC to be at root level.
> 

Hi Ben,

Yes, this series supports memory-controller MSCs only as direct children 
of the DT root, as shown in the binding example. The existing root-level 
path in update_msc_accessibility() handles them, so they never reach 
this branch.

I missed the "memory" parent check. I'll drop it in v7.

Thanks,
Yin

> Thanks,
> 
> Ben
> 
>>   		else
>>   			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>   	}
>>
> 

-- 
Thx and BRs,
Yin


