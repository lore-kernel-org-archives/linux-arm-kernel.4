Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C208B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 12:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LObm3pqb;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBRPbmCH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVHfHN6o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=; b=LObm3pqbzOjP0L
	0iAOeQ9Ihgo1J+Xqb/LL2i01ECR9GMHZhvwwMsoEWg7fVd5dVL3zpzbwsX05QO+MFEhVkHH3xpEVI
	tnkNYXXhMcPuLk8NxpRGzfd7fTiMRBSIKC0Awysepp+b4nambBvUEuBCEVtHfP4AtAaWGzVFVfsm5
	3DTiG3XbsnaOOh894loc+GvyIGfOnjDYhGWvy/TqFcAjJHg3mEUn4MhIVaicnpc9M+t1FKOgNOVAU
	zv3vGtSmEU/P8mqJ1OshqrVTU6/JhaOgZEDW0vjCDctV+vosK0d2HWU6hkOLLIaCesjCgQ30e9m6Y
	bXkBHBlX/FhTvJosL/WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9Y2-00000002B6D-14cv;
	Mon, 28 Dec 2026 12:09:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9Xz-00000002B5t-1Sfr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 12:09:52 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpmQl910149
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 12:09:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=; b=nBRPbmCHVHL+z64M
	TsFTFAc0QbDGimFf6Ik7MMLNvpqQQhjhzN5nYIjeTYPWmbVagRMN6hfn3Q456YsB
	b3VH2a+sct7Z5CCJDRv2naiNjF0OmrhWNJCjeSC8Fier8o86zWaMIhNh6tVDE2Eu
	deL1rP5aaw0iwhSK/KqxNjSD3Ved/EYS97ub8kUazz1jYM2GewjHND+9n9oacd/O
	rjcQsKGQdPLXBuprwQptcmCV1vgUs2YQWs/7hrqsy+K7Ea4Qkhi7mpAhZhjwLO3W
	Nn/tFHPPaBo0Cx2nD8kfZyrryEB/r3qlPPxs9QP82Y3feyo7yRQDkVO+ApIC4ogF
	FHts4Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns53tf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 12:09:50 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso4311873a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 04:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798459789; x=1799064589; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=;
        b=bVHfHN6oY3oasD0rJlohIhopKK5JN81eUtdvi4uHEBq2FznlH65thd16D3EtPk9+7Z
         81i9GyR5KhMcooAfPWvQqYU/6LKF5PygbEOfy9tfTvy4LcOb21/kkcO7KycoRGNsm6Ud
         UOntESQg7HFRfVvNFg2IGMAkU1mhdDAEsy4BDkT8WQkw5kvtr0qVsexEwjJXKv+gwTFT
         eWGvJImVlV8FayjxO6g5PLzOkaHixZvR9S5Tnfnu8VGF4SC6eYJfdr/j0EWs9UAxxOgO
         bdnVTecTpZyhV8JBh0JLYU907hBLv38eAz/ixlWOVztiDMY48PU5PTOxGCGSqrECWX2N
         u2SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459789; x=1799064589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=;
        b=kEQXm671LBygBQOWhE9K/LQKLNf7HfJbnq4AZ2KcPA7SOGDTn8+YVnyUYnNpRZaALH
         lGVpW+59YKSALOjKzZCxER2dUOU67c4ijBLHw7oyr2gT/V8dKpMJVjuA0ullnLsKxP0J
         y5uBkOhm4nfGTc+9R5rvDeo/9YoNoejapWjEWNljDUyN/d7NGXqOG2sgaNaBSzmyBRIc
         NIRLQ5xBy+dLnnk9Vx869bvD3VZI7wj17vSoe6babMsyYZSaQMiH0rnXYYCpaS9gbFk1
         fiBKtqHrp2OG/zUd7zCqsCGEdiazdeYt3WpHRV9Ej7EZQtWWUoyInGRGtvLeNFLv2uyU
         zmLg==
X-Forwarded-Encrypted: i=1; AL+hErFaLA5AoLF6/zYdITWvxMBZvfTDMyNQC2NeatsmuEtaO4oE1EARuvYGYcNBb6oaBv4oWUiKF3hRwE44t1PGmq/D@lists.infradead.org
X-Gm-Message-State: AB4q+uHniNbzHlgvHU7jItIyuJN6jtVced9MFcMgaFm9zkeYzE3KSIFo
	XXTr5BYCdMvWyGRhmUdyLilBAl83ZRJ+IXXF1XVGXH4SH+JeCX31HUYnUm3EUnaHX5/0aRvnfbR
	Rb3IrcAoo6qQVkXbavK74SlC9jBEEsk1knV/rrKGCitSsSHRz0QM2SV0pQYlBfvS3NVuzyY9BuI
	yqvg==
X-Gm-Gg: AZFdTZcHLD+Ym+bjaFDYKf3Hbklr/esjh6QQOLOEYVvO8s2N+d8NAn1eoD9fL43S+tn
	DZs4B++W7e3qPI+yPkA0qwkU09ozL8ciVhI1SYa74NCv51Re8PRl8KN05VBJBAwgsHF7Q/D2mlc
	ceCcMbj5NQKkH8K0o0iVF5TLzO8NzEhPWEKAzxHF6DYKVPxR1uCoVH1CKc3Yqexv2enColRM9yZ
	SCzVR2XQJ+Xg/VYc/FK7GzYHl00btXI2DUFxclXZucicc0C1h44xVn1E8mfWvSzB8tHxnX+5sKV
	bFQh8GRnrNtaEBYjRoQV2fS7mwyNDj6KwfGnnXze41DdXNx5a1UX5UjKYWNqQW+DI5HUj68t7UM
	DzEW4eQnvLuXPeIQGwdyIUumrRKhir7lJ/RbOioRZAp1UaRUUJzZygQUTzq5Hd9qvMiuSLOUieh
	nFq3HmXFUxEVnI2hGTGXPPHVrF04nuTiuyO+90EwRzXJy5F+6G1ewbNDLCxFCRvQvxUiPKxjnz
X-Received: by 2002:a17:90a:51e3:b0:3bb:f75e:80af with SMTP id 98e67ed59e1d1-3bbf75e82a5mr8009340a91.52.1798459789105;
        Mon, 28 Dec 2026 04:09:49 -0800 (PST)
X-Received: by 2002:a17:90a:51e3:b0:3bb:f75e:80af with SMTP id 98e67ed59e1d1-3bbf75e82a5mr8009321a91.52.1798459788606;
        Mon, 28 Dec 2026 04:09:48 -0800 (PST)
Received: from [10.50.9.225] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm46880998a91.16.2026.12.28.04.09.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:09:48 -0800 (PST)
Message-ID: <c7e7a6c7-69b3-4e2f-b39c-df5e091acf04@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 17:39:42 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL
 granule issue
To: Konrad Dybcio <konradybcio@gmail.com>, robin.clark@oss.qualcomm.com,
        will@kernel.org, robin.murphy@arm.com
Cc: joro@8bytes.org, kees+treewide@kernel.org, gregkh@linuxfoundation.org,
        dakr@kernel.org, panchuang@vivo.com, prakash.gupta@oss.qualcomm.com,
        akaieurus@gmail.com, iommu@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
 <31ed6eab-d237-4233-9fb4-5d7a3f2be71c@gmail.com>
Content-Language: en-US
From: Sibi Sankar <sibi.sankar@oss.qualcomm.com>
In-Reply-To: <31ed6eab-d237-4233-9fb4-5d7a3f2be71c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NyBTYWx0ZWRfX4LBivvmrQLvd
 QBrutP+MUKgtfES6aNeD+JcwVSGYefwm5slb6oQxXcqEZvZ6E0rp2Jgjmx2To4hmvdDCuVM+no+
 duGpNRs3HZjvpO+BT1xpT5+aGB/hnDs=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b32518e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=YoVGwBRP-YAlf7rai8gA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: EW1kfWNEt4xMnrRN2QjgqQwRQxXZj-ku
X-Proofpoint-ORIG-GUID: EW1kfWNEt4xMnrRN2QjgqQwRQxXZj-ku
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NyBTYWx0ZWRfXxCm/oonPwox3
 QxqlJ59CgRRGfgBKUVzLDdWKW8iFSAj6tcDnlhceGymxAMKdWq8U/0DGvNamZj/hCKyeFsJj1nA
 tPO6IqFvItVOPslozhWt83tehVXIa07MZOu1T3nqINSEqTMckmq46MMqxlFnp1akvxIHRehMpIp
 8b4lDcpdUzavLBqw/euNgI5ta/4+cnwGkcEWQ7rUktQoPPnttb2qH0EidVfLNVWh4TCAKOxiwL+
 njzBQDA2Fk43H5paWurC9AJ9P9zSAute1WBWpj4E2NYaTuiK/tTchRVv/9xKwc/edUjDdujMpu7
 iXiGQMDMouFLE+gJhk4P7Y+jJVUL90uYS2xz+CBIgVP0RzgIiq8WmSWR+tNrTpVyxBIHcrRqOzk
 jr6T0lIBvodWssIt5nY6uujFIytpchIogNk5U1zEMmXwwbPL40sZVc3qwl64IMacUuhkQu8SYxN
 L23L3sXjySjFhCPhm5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280047
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_040951_514314_E88D0AA7 
X-CRM114-Status: GOOD (  15.63  )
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 18/12/2026 17:25, Konrad Dybcio wrote:
> On 11/9/26 11:22 PM, Sibi Sankar wrote:
>> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
>>
>> Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only the
>> base-page-size entry at the base IOVA is invalidated, leaving stale
>> TLB entries for the rest of the range.
> 
> [...]
> 
>> +static const char * const qcom_smmu_500_tlbival_errata[] = {
>> +	"qcom,eliza-smmu-500",
>> +	"qcom,glymur-smmu-500",
>> +	"qcom,hawi-smmu-500",
>> +	"qcom,ipq9650-smmu-500",
>> +	"qcom,kaanapali-smmu-500",
>> +	"qcom,maili-smmu-500",
>> +	"qcom,milos-smmu-500",
>> +	"qcom,nord-smmu-500",
>> +	"qcom,sdx75-smmu-500",
>> +	"qcom,shikra-smmu-500",
>> +	"qcom,sm8550-smmu-500",
>> +	"qcom,sm8650-smmu-500",
>> +	"qcom,sm8750-smmu-500",
>> +	"qcom,x1e80100-smmu-500",
>> +	NULL,
>> +};
> 
> It's not inconceivable that this list is mightily incomplete and
> finding out whether a device is affected is difficult, or at least
> very non-obvious..
> 
> Is there a chance we should simply apply this workaround to all
> qcom platforms?

Hey Konrad,

We certainly don't want this to apply to all qcom platforms. This patch
tries to cover all SoCs affected by this errata but It would be missing
SoCs that are yet to be announced and a few IPQ SoCs which I couldn't
identify.

-Sibi


> 
> Konrad


