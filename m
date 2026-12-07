Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C98F0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QcluUxny;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxmBHQXz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=; b=QcluUxnyl47wqt
	x/W/pvNxVnb0QNLqXAUrTl8eFDFWukZPAZ0cXRL3vNqVBpYAa01QbclZfQ9dbW+YsxXgsi4ij7PrD
	OkwIQcx0727FwhZ0hto2lx+Y8hxn/IdB1tleRcjSDJXrgInasvmS9jqeff5suWnfROinmiD8s3+n1
	StlyYR7n+LxCf9Nn7rlXnuwriJw64gHyXkbabPYjHJ5rzWfW4Gg9xWfp54FbVs+j+5RGeKN6TaAg+
	Uq2P+jeaUqmhw0vBqVEfSWbmqY6qCrWZ/JRFpx8Nx77wil+P41EZBJCS5Z3v+x7uaRG/RL6ZHpBOD
	ue9rF39nV+72/FkJBjmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV8Q-000000057HK-3Wxg;
	Mon, 07 Dec 2026 09:35:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaV8O-000000057Gl-0WrR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:35:49 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B791VtU4066938
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 09:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=; b=YGXY5CthpeOazf/6
	OYwOk2AhbFwIREZYdj0eXPeY0z3ZEtd+bksl8Cjeg9F9uA5ij8bU1hlLjec4+X+I
	6YXLnEDFA+KgOclXlK5AXNPiU1D2IhKWwbTToDRrX6VGWXMGt+w0QyDknHPq6Nb2
	adYlTfRIiMHECf/JW2FpEK7b0Nfa2n7COzFwrVZSp3McAgZEXuNbLnmI26WWOf4s
	Fc8uEavnxRBhzZPC6ldTftUnkrr/o77chqpm4tAmgdcNAiMZJTM9NwrkSciBIT+u
	pJLbcjxAlHEaj4QhuyDn06jgMnBG+O6ntCbAYFe6nUjrHr7lW+1beVDM9K7aq4o+
	5qzPbw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8g4tg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:35:46 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08491d837so20108735ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 01:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636146; x=1797240946; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=fxmBHQXzC5tRFQoDnd0WoKBSS7Un3qVi5V+joG2UQYXGfA8txsYUZbt4/ozHS8VUX4
         wMjw3CicdvxgxWZEyRIQCFuvvafURU8YiWhfsck1cY8hczXlKzmglBgZAd8hZ2DaBvVT
         GVAdQY/Y6ctd5Lncgdl60ZEnp4NNwEpsBWV351GInLSXQgKzKr1nO6C9eVs+OGRCmWXy
         Oll3K0LhkJJOGUDcMKa5PmuIE0PxbcIRYaPAAH1Rnb1Xvra0Zi6XmJsIl/cjf4EQijwv
         FLf7G2SRFpNImuiK+djEhIVkcVCynTAD/pEPpOK+Q7umORlKazNiZZVBrVVjDsqSPxEs
         M1PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636146; x=1797240946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=J/kZ5wSaPVj/epmI99SnMIaLAQNpy+hJeC5bRy9taTuzCkNy1CB5DPa1f2p1m/zNjF
         efEzD2IOq5dZyuLCXucE1UBJAs4ki+cV0XjPjxelUB3oJvIAxXwOLAtsfHhpbtXrEkvR
         VjLUDhd6IRvacYIyOOqnpdyEAOR1NWU1fB3chUujA3c39NNzXa5xGC/f9hS3zXpQC5UX
         AmzhwkofSgU7AJQ09iPwfcaskFRXO2EnfczGAjyh96SsZMTwt4kBsJKCOtw49aNhhbVb
         TW99YVnV2DHKMHz4/z/ZHWCgqPiu9MMj+UMhwqDzCAyvwjM1YEFGgcgxMYf4FYaff2Xx
         5tuQ==
X-Forwarded-Encrypted: i=1; AL+hErGwodcC7XSV1ThQionZsZxqHGQ/s+GxMDgAEYLwnxXzii/oVQs0C+qBZ28YqYZLR66i8K8L7vpWmQdrBBBRXvvU@lists.infradead.org
X-Gm-Message-State: AB4q+uE9Tr/vwLsG1BVYU1Ujbg7BiO/JCq/fmlabN+hVRiHd6OmWyZmL
	Q8t7Q4QeMciYQjgld/Z26w+8da+pSkMSwoG1XCKkYR1uHRNcmSnt/RY2qzdC74NIPkgUZCic3Zu
	JTtCxbvirHC/hGMDZntmwhrby4BnQxoWlrTEg+kV2iwJ8Mzd50scgEZf7owYhf42YV/DvObVT/g
	qZjXdyUe81/Q==
X-Gm-Gg: AZFdTZfVUN3BzYq+fE8wOv6XS1I1EvnyRDx3q3HmkPrmghR+I30xrcucm92lo7VeYaM
	cR05OtWqCeZwCHz//PZjf5tzz10aEqsp8KitDxD3zi8HkA2gABZJBgTTV7qHy9SNph7XpM6Yt1t
	l42H2ScurVIFSGMRVrWyLKHbJ9EL6BGclszy1PRy42FoiFSipd9YcgkjJhetq+pWNJIc6w3mOEf
	SwRUEzHVShcWL/9SUkRCzd/eTp0AbvKhKWREZTVPtLEULr5tmiHWdM5IJy6btmpcucsxcZ/RH7P
	HxWvJsloQWDqMXyeDeAU9cTsM+miGCeKKV0fNM8w6TgfD8ktTGErPNrXU1y0Gr46CNK5bu1EQr3
	7L4rnaKTMfkugJBOnGJZcjjxjLGfZUJjtICFrbKXOVlBuars9oFK416PxnxYIrBjIcZj0+LZ25R
	zNkQ==
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137675ad.17.1796636146148;
        Mon, 07 Dec 2026 01:35:46 -0800 (PST)
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137455ad.17.1796636145679;
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Received: from [10.219.50.126] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm44963435ad.62.2026.12.07.01.35.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Message-ID: <4ebf1954-75ae-48cb-b6c7-5320b1800558@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:04:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] Fix Shikra q6apm DAI under KVM/EL2
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Joerg Roedel <joro@8bytes.org>, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
 <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Language: en-US
From: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
In-Reply-To: <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXwWZ7jEjdhoDB
 ej1Y3XADDuI6uOI1LLO8Fmhg1ZSOZGkjkTX0m+Wno7ffZv00Yt5IS3okpLMq6/qJ4DU5QWP1qUA
 gvr0h1/x2nAS6wPOXwePS+h9t5TkpHc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX8JXwcxMcuMuZ
 41r1m8gHhxoys1JEg9NYAuTnly5UuVqQiyXuqzvbSNQhfLf9amGpGriijvsX5CJwrSIfi6vKhEY
 gHj305BpVqYtV+9vqVfZ59APKtAvC1lCDXER7/Rf7sk1mqmqHfBJmZvizEtvI1zOqJMHZ/IBjSD
 iWNRxEN6yJI85L4jfpYk18UlO7ibN3FDxL6OFkDlll9CWjxMCSiozsy4atPas8MjL3KoMosK00+
 OCxN7W0Tb9YmfeLKv+Vpnm2SfrpBjfeGs8b+infkRuQqJXWAJxbGjrL5jdN6P3s9GLkAIStTfvE
 Ts315+5Yf/tRnwHVqciz3jmt0B8CUBkUfOesb53eYOb04aGGJCXLcko/N4RjOYHaxs6MxnKK+u5
 N4ESaVg8HPhvx6gbB6zTiuPQ3dJ/5NBPEmA/urABv1GRbAlHct99/3IMlQyy7xmYSq68ulMeWoT
 6/4HRoBmrZq4l1kHVOA==
X-Proofpoint-GUID: 077If7XuxXKmaZj2Ii1IchbDiOEwkIZl
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b167df2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=V1-wt2J2GonCyJzUp-8A:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 077If7XuxXKmaZj2Ii1IchbDiOEwkIZl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_013548_176842_3928610F 
X-CRM114-Status: GOOD (  16.12  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 02/12/2026 16:04, Mark Brown wrote:
> On Wed, Dec 02, 2026 at 01:25:08PM +0530, Mohit Sharma wrote:
>> Shikra's q6apm DAI is hosted on the modem DSP. In the hypervisor
>> configuration its shared memory is assigned directly, but when Linux runs
>> at EL2 it owns the apps SMMU and the audio stream must be described and
>> mapped there. Using the normal translating domain causes context faults
>> because the firmware consumes SID-tagged physical addresses.
> 
> You already sent a v2, if there are changes you need to send a v3.

Thanks for pointing this out Mark. I had already sent the v2 series 
before as a reply within the original v1 thread. The series linked below 
is the same and does not have any changes compared to that earlier 
submission.

I sent it here only to correct the threading and post the v2 series as a 
standalone thread. Apologies for the confusion.

Thanks,
Mohit


