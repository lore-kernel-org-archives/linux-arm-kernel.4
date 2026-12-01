Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6688606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 00:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IozpcLTp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYHHrFRa;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cr3oZ4Y6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RnlJz+NXb/E8jpApIDemOky7GQpl0P16CojEuRP6Qns=; b=IozpcLTpxaEc2N
	yCq4bzcdk5fcSIM0DHbVh73RJaLyR71em8+PXlSgE38doHXvwDybsGRaK9wDuO6yKLhLp1UxpnOB4
	77lz2HVBrkv7j+ZjLOlEdFMRIcrFpYzQ2rmN9k8LIEHWkC1FQRnoAXhtVc38DdkJNykL9dEmP46aj
	l2zFZkL6ayVGQgwW3jutcNPxkSZov4q+sRJJOFT2NVuWPUNQX2IefmJHe3OrOyaacZTo10yHLiwJF
	5xDTLdGWoMhPD/30VLK2+uFzjDxsNWiRSoP/pcs1lR//Kp6ZMS1H3CL3+X3jOkeFkC+lzql9QK6pO
	zTShdTE5D0f2Rsl2Atkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYC7R-000000069jx-3l3S;
	Tue, 01 Dec 2026 00:53:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYC7G-000000069jL-2XJ0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 00:53:15 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10WiJc3987073
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 00:53:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RnlJz+NXb/E8jpApIDemOky7GQpl0P16CojEuRP6Qns=; b=OYHHrFRavJYKMnBH
	+IItHz+hzqRcp0ByVdCqKfkElGoRUjfTScJnPxxa2LukcPU2GvJO9TY4CgkBWzYg
	+ffNyiBXEeHxkrnfJHQhTt0L55/GK+YB/7UcISDsD0OFzc8vj7lHYA0mAmeySEAo
	AKZwXbcWB8RIzVedTuEVP5Jyo+tcM+cTHN4qN4WAuwSfdWbPh/wAr/moJNR2DnBp
	fzczaAjCWp8S3Z9r1AvSQqjU0wLj/N7PhGEJdjzAXKrm6fr5VLeK5cC/g5KkY01k
	sPxD59cPqhG4gHW5Ki6LzxhCcSfuDDYGiKZ6o+2WIyYRbmJpzx0gmiVDK72sbIUk
	vXNZBg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgry3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:53:05 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1656507a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 16:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796086384; x=1796691184; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnlJz+NXb/E8jpApIDemOky7GQpl0P16CojEuRP6Qns=;
        b=Cr3oZ4Y6Z3H4E6zX52CGGEAeOJZTFRLwrugqWl2WfFReeFGXIqIDm2VSxdQJzE1QgM
         P6C7PmwLzO5WrXcdk7iBNISUBfjCad7NoToNylODbTVrJuI/TEIeHeS8Fcn1fyWR5hR9
         3UYS+PCs8D1QLpqMYkkwt12vn+EQOBKaMuQ7hGBCY4wnXfEAY7Noin3yap0nYIVT0POS
         MZ0QFN6NRRi8HKeYGgshlNUQqj4Qm05yykBJ8Y+1W9RRUApd7p6eE6Quz44cnBtLrrA4
         gi5qDfzzLD1vB7A8yFP8GbkQVVBUASi8Y5XVMviU/u7Ftr/givmHxazKGtlsG4XynHqh
         vDpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086384; x=1796691184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RnlJz+NXb/E8jpApIDemOky7GQpl0P16CojEuRP6Qns=;
        b=eu+I0dr/aD4sXppipMGOiUvz2pd3jVFXkUrVnXCymTeIvyCUid5aC4N8OLHolRCONj
         +yS//s13vUT2SkY++Bk2r+tpikB627MhUpFSDlRnH6YaIR/wrfI4ivR8+V1XGFA6smdf
         sFWDrgnuArsN1zUVutpsBeSbH2tb762guMYATiTJxCmxJB1fehk7m9qz4J3icLU1wTqo
         azCECIp2MFWCLa01C4xwfMTZwCRAqPAniIejyGRKIOwktdefInozEDGgsqnBP/cbLq6Y
         dBDkZtlNncBQp5PKbtkm0pYN15n3/mmmV2KXov0g5EV6Zcb9PwTen6EiVkMlm5en3D8U
         /GKw==
X-Forwarded-Encrypted: i=1; AL+hErEZo4n96jOwzH0uz0kSST+5KVI2sZU7zSxGR/TO4MKsPR0AqBhRIgS3FqGamM/mEwPDZKshh37SiR64dIswqT9H@lists.infradead.org
X-Gm-Message-State: APuU4Z8PM+Eplp8Ahlz8P59DhryD00fbmcZc+yfj6kP4DP5obRZoL5vy
	JxAILJQr74zfBcwfIXjTy5cVAtUPBSqp21NQK8ldRSHAyHKma7FqJDMkL4Ihadd3GSD7LE3L6fX
	ndwP/41pcpqUpkFcWT9cL9qtbVX4TqhW8honTspUrMkUaofs72exOAmy7JuQ9rwI6GQHhvZebdt
	r/3A==
X-Gm-Gg: AZFdTZfdYHo14UQLYunkecAPI3BHUQqc+juF8jObQYqidXj3oNIgoyzPt9TgDyja9TS
	y6fTjWELHgG0ly95eo4ceYWlTxaJrnCIpVlWq1xXiA1xKYF1KE5tl9pUXHXZ1GSv+UPe6Re9r1z
	ngu43IoUmUDIsWoM85ijqXRmutUhRf7Iwm0S9PRB+Lp4zcW1tPqnF8mhj0Ks3oiZXgm2rvI+AWB
	zX5p6Mj3omBxhfGiLT4lMSVEJlCznbyRYcvb8798q7frgLJVLTT7pcPCi7rcCdcY6Ddr6marpju
	/sTMyNvTP1bqo23qE/2j2ln/8wxnSL4gsoyH+usRhKubb0QIaen4Et91XaR2cBlw8pcpqusqSOX
	rWQUVhsMMvFtFPFLW2FifdZ+zYlCuG19++P8oW00hY1X7/iFercwjGcwo6TwYn1dbDQCuFXfPSL
	ZtlW/kMazJTaQLDy3BsOxED7vE6PQEiBPfRfqS
X-Received: by 2002:a17:90b:2e49:b0:3b4:625:3d2f with SMTP id 98e67ed59e1d1-3b41cb212bfmr32199830a91.55.1796086384251;
        Mon, 30 Nov 2026 16:53:04 -0800 (PST)
X-Received: by 2002:a17:90b:2e49:b0:3b4:625:3d2f with SMTP id 98e67ed59e1d1-3b41cb212bfmr32199806a91.55.1796086383752;
        Mon, 30 Nov 2026 16:53:03 -0800 (PST)
Received: from [10.133.33.220] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b52dsm58737116a91.5.2026.11.30.16.53.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 16:53:03 -0800 (PST)
Message-ID: <167a4a92-e1b9-4f5c-a345-110e71bae819@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 08:52:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] coresight: tmc: register the crash data interface
 only on probe success
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach
 <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Tanmay Jagdale <tanmay@marvell.com>,
        Anil Kumar Reddy <areddy3@marvell.com>,
        Linu Cherian <lcherian@marvell.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261130-fix-tmc-issues-v1-0-fb0893a65bea@oss.qualcomm.com>
 <20261130-fix-tmc-issues-v1-1-fb0893a65bea@oss.qualcomm.com>
 <840945af-7f07-4e3b-87ea-c585b0bec7d4@arm.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <840945af-7f07-4e3b-87ea-c585b0bec7d4@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMyBTYWx0ZWRfX2mb7qYKbf0yl
 /PteWkNtvg4+HiUY//ExQjRvCOmONvZmb86+nkSst5sycR7N54eXybroD/kqLtZFWDN8dpLlT2q
 6lI2780V0cMv4fL5xcN7PgP/DUBtsb6P92wK+FSMDkoquO9VmJd5rmGIHNNeeGmPqKNVpr8PtKA
 zc4Zvi02liNI9EaLtLX13PnJofsFwq9mOSH9W/oPjTHD6vlGBt/Br4BOoTBQ3K2m+jjK5IJaO2E
 YGA8L0kJIXSNRzSbX0S5jvM59pcbfWmKumI0AxG/rzVK5BhNwF9U2prxn0KdijiFJwgy6ZM3xcN
 u8LVYNMVcLEjDdDkWKCQgi7c049p/TY5QiS+oHLiOq2kjE3Ch49nHPKFgmDMEXHJnVQltBa5/T9
 WYhQ41d75HUvhc8Fy7K6NbNzg5c1N2bdwjNQThURVLSGwDAK2+UzoPurvGLL2hDTFJBg1iAiuaY
 K3GD/Do8Lz4PIZwykig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMyBTYWx0ZWRfX85QTwMpkweaW
 dFPVSwrtdIpcAIlhUfhaXH5dJoI2fJcp3uSSPOjPg3QxbWVSzW4kAmlVcLHxrL2zlIGH4vqrYbz
 yxSOYCyZNhGSTzgk7hdu95U2chlPPx4=
X-Proofpoint-GUID: SXi4BcFVxwuOQ4QYm5CI-eRLeOGOjKd_
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e1a71 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gX7ErAhZNFoD48ESzTYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: SXi4BcFVxwuOQ4QYm5CI-eRLeOGOjKd_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010003
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_165311_185523_42C6EA9C 
X-CRM114-Status: GOOD (  21.61  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/2026 6:49 PM, Suzuki K Poulose wrote:
> On 30/11/2026 09:22, Jie Gan wrote:
>> The crash data interface is registered after the out label of
>> __tmc_probe(), which every error path jumps to. When the probe fails
>> while the reserved regions hold valid crash data,
>> is_tmc_crashdata_valid() and tmc_prepare_crashdata() log through
>> drvdata->csdev, which is then NULL, an error pointer or an unregistered
>> device, and register_crash_dev_interface() can register a misc device
>> whose driver data is freed when the probe failure is unwound.
>>
>> Only register the crash data interface once the probe has succeeded.
>>
>> Fixes: d58a70bdab57 ("coresight: tmc: Add support for reading crash 
>> data")
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Closes: https://sashiko.dev/#/bug/linux-f23df7b7- 
>> bae5-4fa0-96ef-4e83632058e8
>> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> ---
>>   drivers/hwtracing/coresight/coresight-tmc-core.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/ 
>> drivers/hwtracing/coresight/coresight-tmc-core.c
>> index 0ef4b817b297..754a9b10b7d2 100644
>> --- a/drivers/hwtracing/coresight/coresight-tmc-core.c
>> +++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
>> @@ -880,10 +880,10 @@ static int __tmc_probe(struct device *dev, 
>> struct resource *res)
>>           goto out;
>>       }
>> -out:
>>       if (is_tmc_crashdata_valid(drvdata) &&
>>           !tmc_prepare_crashdata(drvdata))
>>           register_crash_dev_interface(drvdata, desc.name);
>> +out:
>>       return ret;
>>   }
>>
> 
> 
> Goto for retuning just the error code, doesn't look like a good 
> practice. Please could we fix all goto out with return ?
> 
> See:
> 
> "The goto statement comes in handy when a function exits from multiple
> locations and some common work such as cleanup has to be done. *If there
> is no cleanup needed then just return directly.*"
> 

Acked and noted.

Thanks,
Jie

> 
> https://www.kernel.org/doc/html/latest/process/coding- 
> style.html#centralized-exiting-of-functions
> 
> Cheers
> Suzuki
> 
> 


