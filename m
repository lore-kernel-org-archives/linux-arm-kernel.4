Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E666606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lmqKscoa;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrdWes2M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSvhwzcV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JBdu0ee2tmJfx5t3OA16RPpxsfswq4PIlcXwH6o5v+8=; b=lmqKscoa7z3BPZ
	MH5B11jdN4P7L9cn9ujeS8dPPnDQBnnCJA2RhbC5S4XfV5IZmShrBUHe0uvV+CuKA7xVrlBsshjdB
	XOdWqWj1+poSzPZucJCpQmln1xLztbbdU8cAxyDSzIuAsXuw0mo8DqYb2oBnxJsvs1bAiCHE5ycaf
	+3vM4GUQ3W9JlHlncJZuWX0Yke6BmUNMmqqsevKEZYbrPiqTgT9IgufkoMHPVXPpUEzZKEg74ps91
	d6Gl8IrhRskr+SzFn5URKf/hwpiTNwF6ukzhzzaGH+6xhGrwSNyEkh/mWdEkJQuDMslpRb0MqIuJg
	ZpKkErJCxerUF5lXxIoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxQ7-00000003u36-121E;
	Mon, 30 Nov 2026 09:11:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxQ5-00000003u2Z-0jnD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:11:34 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhOM787207
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JBdu0ee2tmJfx5t3OA16RPpxsfswq4PIlcXwH6o5v+8=; b=JrdWes2MOllXLm19
	wrkACUzkxH0feFPtwD5+pxZD+ymrUizVM1mVMh4YkYqJXleg0xmjbNADpycdSn/7
	bjNSmZ3uhIwRvH/rW3glznvn/xyuXxRZVfRt4FherTrWGr6aN/6K5/CAQ6juCYdw
	QV22vfKQblCbUzf4yIAg2pRqQDiPGQM+0PX7CfdCXEX2+rYpYaWiTnmf5kV9RycL
	z7Fm9Jo90V4Dt3Ea5UaFpBHYijNtcuKEbXsW8EARkcr5xl6efHq0Nxar31yXHbac
	+I0G2Byacxo06krfWbuR30p9XcmUOJXBawTy2lsLohoqcdPX2uTVOluYnZz3yzdS
	/vWXYQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89deb1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:11:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38531c1a566so9157208eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029892; x=1796634692; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBdu0ee2tmJfx5t3OA16RPpxsfswq4PIlcXwH6o5v+8=;
        b=SSvhwzcVSkxqDjBgueoipGJr4nm7AMAw22UnLsUVHlKnJ1Jc/LNuoLrBudWeNBeNib
         kOu3AWPgajLdHzAT3aurROLd91PCllQ7p7xkgQIyQMvs4cIaTezLpJLDpCxuHmWF0+5a
         EoVM+aEcMh5rmdZEK2rCEwlRW7AYIkOOwShfulvL4H0/QgIpseE3ckKP0cEVhul14P/c
         eCs6JVsPHh0dl3KWvwpARfaQ1ALieG4T0B0VqG6cmSkJoqEa2Reus14K/qgy3ln4UTke
         /TE/zvDEKlkbNVU0Sw1yOUm2IVJgvG4fhsDmyK9lMbBzxHIBjRS/Z8G9+UMgMqdB9FmN
         GMlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029892; x=1796634692;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBdu0ee2tmJfx5t3OA16RPpxsfswq4PIlcXwH6o5v+8=;
        b=CIsYEbA0qJJZtxTSw3ZPqQxqD4qCyg0QBtL9gzaiCQxB1Hdr/H6G9bJlSD2ivzQU+8
         6q3xmULoUcUDA6fNFgmgkDD5K3gJQsV/ps1g9mRNIrftDmATMJVr+V9VeF6Upgh5YFja
         NcyiFLxBgKIz2iEhW+eswjDI1s06U9I+7aVoK4MM01EJAgqZjZhXWxyzRvofznZCHnOi
         mJDJR0YS9Eo8s24Nmg9ANhCA8f4nADZ4S11cAar/7noyrRc4jaumow7VwGtDymhCdawR
         QifKue0RxD/S3vLly2J8NwGgeWijFaldJ7Ybt+CSALaXCiHLtqoJEPzh2LnTnU3V+Icd
         JjEw==
X-Forwarded-Encrypted: i=1; AL+hErHCBMk89Nq3AotvgXa9CX4bva4bqDrR2CuzlX0w10/Pf/amO54AXzWjhgIDuROdoiz5QfoTqmGyJx18BPW3kocG@lists.infradead.org
X-Gm-Message-State: APuU4Z/DN3v1VaEV1DIs7rvkrC2HwL1tItj14XEostmbZ6iNEaFJO+I/
	CaI5QsxOl2hlNM68hndjD7baJsiIF8K280IT1vf0waJK9Puf8qfSGCTsjM5p3qheuxp2grrh5Qt
	SRoto6GbSpHlPvoTZTbbcpia1s3wEGiKeA0XeaLoaEWUjMgI8+IbV0+4fm/zPLKOEMRJNgTsYe7
	U0tA==
X-Gm-Gg: AZFdTZcaUpNAduSBSLqobtlJsKQng3jXsriTPCSn56TgpR/LF6l060KJmIvId6RbNaR
	zCpRJuP6mSU0slVXGeihUkXOGPLlfyo/BPkych6/y+uHPQoT7FNpT/LMn/hwjrzNqY5K9fd5yVO
	CoWkq2YySzIw8pg+TBO5M+6ArUMFr1Kb0YW8NRIrs/DCw5Mfu0Zwk4Nm5IhtTwe4sxQtOlycim5
	RyZdX1uypm9gBKfX4rRlLqMgL2Q1UT6vhlJmpSrE4NjH0Rn09EIB4tPvd2hewSgdjcEIN8/o70L
	f8YEfi6TUPKYcYeM0LVSmG3vJDBkXDHpt86rnpKtAIdvjps0WCRSKgnZdgAvF5Vu2D2z3urk2+k
	meodJ0ECXLP/Rxf7oAoFQ15YeGawQx7IBlAZK0YF7wJMHN1qSG7SMXOeE7NNXlJdu7WpojW2Cur
	HkdoU=
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr22756325eec.18.1796029892024;
        Mon, 30 Nov 2026 01:11:32 -0800 (PST)
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr22756294eec.18.1796029891458;
        Mon, 30 Nov 2026 01:11:31 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm21530614eec.4.2026.11.30.01.11.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:11:31 -0800 (PST)
Message-ID: <154b04aa-8aa5-4110-b452-a5bb689471b8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:41:23 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] irqchip: irq-qcom-mpm: Register MPM with cpu_pm
 for RPM notification
To: Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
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
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261118-b4-shikra_lpm_addition-v4-1-46ee87e22576@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Vlcs0uXa8aOYQD1gZvlnbyeIIkhYayc5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX0P52EJeiHauH
 lpxGUTuuCrmLLJ7fXzxVZZNJMAaKy02hn2jf+w9zv7lYi8eYVDvINQZ7Z97UdxiMD5mt6T7rxlE
 2gTl+OJyCJxFNIg501PbN8s6o3WZCYY=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d3dc4 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=dHYe8hj7EUyGeaWijnYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfXyolH0YLaRIYp
 PFobdtvekDDv+pc9TVl55tVMOqJuVV4rscxhngM4Q1hrl0pNGhJZPlOToHiYrToN2Uhw7XIqaEp
 6l2z4Wo7RslVIW2HE1VwADN9BVzpCFOV/iyGEUiLvV1BbUsuKAFgpzLiMehfwZw7ULXbdg+TAxn
 n43z5cZWRNGoPV/7IK9JWPW2YMC+l4K2WTNutAc09A2mXdrW13oxrOTp6sIrMNLKYfg+1OtyqRj
 Bk82TbseYO91iCcPm51YyXD6M/b29IcTSsl5eCoFl/xiVNW8QUBQt70ArTlbewB311C1gVPOjQn
 2QL0wCsgNCQhmzKXbBfzLqjWhYbVq4mva4EHyMpMmFPkgi1QiJQ1D7+V2Cw0KXmkWgxNwrnf2O6
 +mg/6Ne5aNgxiGKgPVyVWSmquj0DVmezl1nZDtQC0WFO2ZPOquq8ybFEdkmIfEKJ/H2g6CmAa70
 Kc7g5A9D/USkeb3/a7A==
X-Proofpoint-GUID: Vlcs0uXa8aOYQD1gZvlnbyeIIkhYayc5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_011133_240391_A48CD3D0 
X-CRM114-Status: GOOD (  23.35  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 18-11-2026 11:36, Sneh Mankad wrote:
> MPM irqchip needs to notify RPM (Resource Power Manager) processor to read
> the latest wake up capable interrupts when the CPU cluster is entering the
> deepest idle state. This is done by sending IPC interrupt to RPM and is
> implemented as .power_off() callback by registering MPM as parent power
> domain to CPU cluster.
>

[...]

> +
> +static int mpm_cpu_pm_callback(struct notifier_block *nfb, unsigned long action, void *v)
> +{
> +	struct qcom_mpm_priv *priv = container_of(nfb, struct qcom_mpm_priv, mpm_pm);
> +	int cpus_in_pm;
> +
> +	switch (action) {
> +	case CPU_PM_ENTER:


CPU's exit notification decrements cpus_in_pm without a matching entry, for the case when CPU is already in deeper idle
state when the register for CPU PM callback happens via MPM irqchip.

To avoid this, one possible way is to have additional cpus_entered_pm, to track. 

               cpumask_set_cpu(cpu, &priv->cpus_entered_pm);

> +		cpus_in_pm = atomic_inc_return(&priv->cpus_in_pm);
> +		/*
> +		 * NOTE: comments for num_online_cpus() point out that it's
> +		 * only a snapshot so we need to be careful. It should be OK
> +		 * for us to use, though.  It's important for us not to miss
> +		 * if we're the last CPU going down so it would only be a
> +		 * problem if a CPU went offline right after we did the check
> +		 * AND that CPU was not idle AND that CPU was the last non-idle
> +		 * CPU. That can't happen. CPUs would have to come out of idle
> +		 * before the CPU could go offline.
> +		 */
> +		if (cpus_in_pm < num_online_cpus())
> +			return NOTIFY_OK;
> +		break;
> +	case CPU_PM_ENTER_FAILED:
> +	case CPU_PM_EXIT:
> +		atomic_dec(&priv->cpus_in_pm);
> +		return NOTIFY_OK;
Decrement only if enter has tracked the CPU.

               /* A CPU may have entered idle before notifier registration. */
               if (cpumask_test_and_clear_cpu(cpu, &priv->cpus_entered_pm))
                       atomic_dec(&priv->cpus_in_pm);

Thanks,
Maulik

