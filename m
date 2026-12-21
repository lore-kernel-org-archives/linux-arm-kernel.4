Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4C0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 05:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VT3zn3Ba;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N2stc2Nm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVPCMxGU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=; b=VT3zn3BacpkuCG
	pUBKxmEPfQpYJ4cbvrKfvMPggiGp6/fcSVabGn39NfZvZ1P1MwT7BvwaU0k1Qqi74W89ndli6gWZd
	Az/la+wPMdaMUpQA353YRNr+Rg9cx6BUnSOtlYHvX3PIqEUUZSLnc27TiJ3lakguIOkyx6TIXcfSc
	5F7TJ/oS8OWjirk7iC5sRci7FqDGGr1uV1y3N3k56iqK52KQ6wh6fNODyN3vkPISj9foZMxSbTrq/
	qIdg1y44BYZQWfz+Ivhr8xOwDOwrbaXd3K+pT/cBHltawHcRGDxN+u0wymvTmcqHIR3qyok6qvbDV
	x6V3yXFmY8+Lq5uSFSZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWKX-00000007EJs-26d9;
	Mon, 21 Dec 2026 05:53:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWKU-00000007EJV-45YZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 05:53:04 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4alJM951655
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:53:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=; b=N2stc2NmZQ0FNH5H
	Drulys9r2ZW9RLFnwCECSVjnV1JjnqzXIHcTPdXzJhi+ejjJ+WGtKSqcP4/uhFpq
	rCXzK4lf6GZ9OkTFQZHC4hCCsTSsvMuIQVN1iXRxjGX22eX7VqedOogiuyoFwSwz
	prj4DLat4haGXhvWluv2msGb0pvzaW6GX9YzqXn4xpNvUVUdzMWU5e3zRIDC0bba
	/tZjWil7Lxc3AbjtUuVcRrADt6PojQcxMtsWPhHD50+a7r6wEiI9zyH8lSTyH4bG
	TrudL2vvQVCykErS/mI8XRPCcoCZ5pxeKbeGoRSciqD3dKFmefWnkGsLdHfXqUuw
	9p1mSA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8mqj9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:53:01 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f540ba08b3so34164195ad.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 21:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797832380; x=1798437180; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
        b=iVPCMxGUcMLgGjh4GHJLgLQyDz+Dw4hhtGX8R5PXetUJS4wzC4XmnKRGIfiSohxEdr
         YKsJ+tv2LnOhFFS3Amh/HAbyuQx8KaHmsJf+RQQe7rKfZm97LMOV0LZ9OgJIqZF+zYT+
         O1uDmyBnRMygrDlzE/CqpkQagPYXgANdbB+Rhb/o0wOfBo2YETDvDZAvqjDLQXroQ+RT
         WuQvDQf3hWQRmiaiiAJqsrzVsfv0h1+EIjUFN1dpkXyquAuZQnOUcq/RXvR80yH/U8Cl
         AImxhgGneCRUxYLl1sE6b94ONpzoOEyW2a51bfez2LdXHaS7qhqXYq3EVSW0TF5yByKi
         yYbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832380; x=1798437180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eyaQvPQUd3s4JJhLDWPCnEBo7XLZs0lZ0J//f+LkxJI=;
        b=mnubxzrmRC3OaSSSr770KPNqvIEJCtkf4QTNu7fGW1dRhsTpEc1CqucNdBkGpVTeGm
         ZmqgBgbxcWeEEAkcWnVmIkboYRu3DcA6kA+epPIMX8ENAW8oPlEZrzQRwUYoGc1DYM9h
         ibAx7Yi7cypRZawONi32O7jA1eiizlIGEQhrnayjWdk7TYrG4pN5yrz8Ut2xZ9fRLZOS
         vilMKfjnfTKESZYuJWbPJQx2qOT+wxt72KBtYFeEiZoMFaCXNRIEa0RWv+qUbaMzTEU5
         GT8bLcXwt4VjLO71jqb2oS9p9WrJ/o3Cw+dJX/ufqyl7EGd28ceQaYc+bCNdoBK5kLLP
         rFEA==
X-Forwarded-Encrypted: i=1; AL+hErH5s7dkcYXZUshA73PMx3iIdsd0/1JPDzZZLBsU4Te4dmglRQ6QabQoyaFbChg4QxOEVSJrr5S9v66JDLbasHvg@lists.infradead.org
X-Gm-Message-State: AB4q+uGg9SQ7WgpFIpqka/2K2NMveeoRnkYvI9EzLASUdiHDWlNHjVOR
	5kAp0I+aD5MVX7LxAvP77cCAYAdDPjNRkbZOSwqqPvtw+HqXX/caTgl2JgQQfZTXusIXjHOu4v6
	Bz9lI8S9kWS9oUOyvZgvcyuj3VLJnjmfJOZtCHBmo/Yl3NQBFqLrmSvhC3i4iQHXMfAgfrzQYhN
	x9ZA==
X-Gm-Gg: AZFdTZc/TcKiKj29TvWQQ+cfbLRh4S2YoX4aaAs4qSN9zv2TaiyYHVz+08tCxJySGmS
	VHOWSQn3CuhruS4C1SUsFghVYfH7ks/ebZBE79+0PffRRRXW6pcwLZVqaMTjv5p9CsOFQaaqYy8
	XR92mLNs40jNYnSuY7uIBObylC0bO2ZHRnaPYIGZ5zR/GA+ysAYX8uft5bqUoNcDYd7yOll3Ab9
	61q74z8VV4RPWEisl3TB0BZeBIVLYSIa2bbDubI9rvp2cQQYb1c7bd6bMFbilkxb8cr0n/+MY5i
	Z16J7isDa6OqNE1+IEjtFRGmlpcFyiqHSrW01YNmrazEQBbPGQCHM/RyZE3E/OQheXG8AHQqct1
	t7BXWx0+96NVGUjoO+saD9FBlsuzmPN/w72GhSvASZl7kCbu33xHKDxlSqaJJyvP8iYR+z1s8HL
	+IYsXeZ1jeGQ==
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr48841655ad.59.1797832380366;
        Sun, 20 Dec 2026 21:53:00 -0800 (PST)
X-Received: by 2002:a17:902:e544:b0:2f0:2207:f163 with SMTP id d9443c01a7336-2f58cce4407mr48841555ad.59.1797832379888;
        Sun, 20 Dec 2026 21:52:59 -0800 (PST)
Received: from [10.218.2.197] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm29469695ad.33.2026.12.20.21.52.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:52:59 -0800 (PST)
Message-ID: <81bf0b76-65e1-4e53-b719-343b99bac0f9@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:22:52 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] irqchip: irq-qcom-mpm: Register MPM with cpu_pm
 for RPM notification
To: Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com>
 <20261118-b4-shikra_lpm_addition-v4-1-46ee87e22576@oss.qualcomm.com>
 <154b04aa-8aa5-4110-b452-a5bb689471b8@oss.qualcomm.com>
Content-Language: en-US
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
In-Reply-To: <154b04aa-8aa5-4110-b452-a5bb689471b8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: zKEk1Xb2XabuhgRjt8vVrJi-vfggfTKJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfXxQk0nmZZNEls
 zuXSSeMyqVpWH1XFyKUQNsnGE3jOsl0O4KPxs21CbevRl2ATrOMd2NECJ0O7Mnf26t5Fhnw5hLT
 5GJgSW6ycfGxSJqsPOIxSDwD6DqCBsk=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28bebd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=PQ0hFc4EjGqxCFXBQIEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: zKEk1Xb2XabuhgRjt8vVrJi-vfggfTKJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX3srrAjXXGa+Z
 0Edqpu4FfTH+Cd9RnVA81ejhreQU3FFgt6thBhEDFd/ZIQ4tvvqgqU4gNOTtFTQ+aWbKNGsqHg7
 Af1+L3uttOJOyqjsujG/dZ78wn7ihEwQjiTgEIywMzkGI7MFsoPtwmON88lTaABU6c1+VpoLHBM
 LnDNnJfQUCzo9Q5yL9sr4GtsDTrwAkr25lQCnTS11+AZ0P6iKy8Ghq+umGtEaCJ7j4IsSK3w28A
 bNZDNPxKR/hAJVGU8g4nyNTvpj5RAXthOz+ueRo/zYRyVhTMCdf8sY6fSUWFUJkYtxHwOAn+0RT
 K29vOoPBokVIwUdr5McvqU7k0DT8JqJsbWgc5mOEnt3J1XNO9hAWiwQZeHBssMsAI8rqjnEJ6rO
 2Eeb45CBFMyW/YB98kPhp6mAWMzn6KwGip+DCFxYwtN3mNujv0r/+TNdARhL+PUF3w6v5Jfsm9e
 OfNdGr2kQtFfSJaFn8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_215303_130359_FF21F2E6 
X-CRM114-Status: GOOD (  21.88  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30-11-2026 14:41, Maulik Shah wrote:
> [...]
> 
>> +
>> +static int mpm_cpu_pm_callback(struct notifier_block *nfb, unsigned long action, void *v)
>> +{
>> +	struct qcom_mpm_priv *priv = container_of(nfb, struct qcom_mpm_priv, mpm_pm);
>> +	int cpus_in_pm;
>> +
>> +	switch (action) {
>> +	case CPU_PM_ENTER:
> 
> 
> CPU's exit notification decrements cpus_in_pm without a matching entry, for the case when CPU is already in deeper idle
> state when the register for CPU PM callback happens via MPM irqchip.
> 
> To avoid this, one possible way is to have additional cpus_entered_pm, to track. 
> 
>                cpumask_set_cpu(cpu, &priv->cpus_entered_pm);
> 
Sorry for not replying earlier, I have taken these inputs and sent v5 for this series.

>> +		cpus_in_pm = atomic_inc_return(&priv->cpus_in_pm);
>> +		/*
>> +		 * NOTE: comments for num_online_cpus() point out that it's
>> +		 * only a snapshot so we need to be careful. It should be OK
>> +		 * for us to use, though.  It's important for us not to miss
>> +		 * if we're the last CPU going down so it would only be a
>> +		 * problem if a CPU went offline right after we did the check
>> +		 * AND that CPU was not idle AND that CPU was the last non-idle
>> +		 * CPU. That can't happen. CPUs would have to come out of idle
>> +		 * before the CPU could go offline.
>> +		 */
>> +		if (cpus_in_pm < num_online_cpus())
>> +			return NOTIFY_OK;
>> +		break;
>> +	case CPU_PM_ENTER_FAILED:
>> +	case CPU_PM_EXIT:
>> +		atomic_dec(&priv->cpus_in_pm);
>> +		return NOTIFY_OK;
> Decrement only if enter has tracked the CPU.
> 
>                /* A CPU may have entered idle before notifier registration. */
>                if (cpumask_test_and_clear_cpu(cpu, &priv->cpus_entered_pm))
>                        atomic_dec(&priv->cpus_in_pm);
> 
Implemented, please check the new revision of this series.

Thanks,
Sneh


