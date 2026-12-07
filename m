Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60DD606A697
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mhgfEYhQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IgPtDot6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InYpIaZV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=; b=mhgfEYhQSNTrGg
	QJBVfysUdU0Z5wwjiLfXiCie2yIEK8sF9vdpPi7tAwGHaLJ3U4buzIF7QfMSkF5gSKT99u9bAkL6N
	tm2m2P0gZeMu9KwXCZUOXK3wzCeGmLy2xSuMvgGrufqjl98ncfOxXdqXYV0XMSAHjbMZnBmgiKVz0
	Dmehluilszzga3zC1pfeMFPc5Ra5h6gK2bRDry5RZroNZjaL3SxGIZocGunU6ISXwAgG1ywtrh59M
	WtFP3B8KTTK9VBYdb/+LxtAM+KptTI1naz5q5mfhNhn3G8JVA5HJaLqy3QXHbpTXPptGK1N+Ef94M
	ENGQMtZh8dosGtKTWYlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAO-00000005gVH-38yH;
	Mon, 07 Dec 2026 12:50:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYAM-00000005gUZ-4AGC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:50:04 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7QF840457
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 12:50:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=; b=IgPtDot6gvWQLPHp
	VcgUTo2KfcEkm3QJFSkZBTZiu6WMfSwjjUSbqL7TRLTpgnKj3zPD9S4wFJ1W4UlE
	zARNT0At6vmNceQteLXsB/kZGxcHGA3VoVoAZSS11uayvO1isbQyJXqopVxD70tE
	IDxwsKSJ6Wx8IgUPQxqRXFOBfae0JqHt/v6UEW4XAlBBx4qlDtjomSKskYbz93OO
	UPC1ANKx0EKyRDnJnNbOBgvHjsz3Yp43gunVZYnfVWaUFuCEF2lez3rJx1CQb5aH
	i3jPW7asZp9x2j6IFDaZyokC1qU6HUjnFhZ4oT7A1iBbn2QUBcFG1hQLngK0wM4y
	VETHzQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hmwr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:50:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2d54356fso7336631cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647800; x=1797252600; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
        b=InYpIaZVMykNs1IPWpjDHKeLOmrXTSsg4qYxSEorE4XmkU7tLvmNnX9Yb01HP4fYEi
         6I3vpAcqpzSbsGf3WnFA1AfnKfGlpxj0iJzVRWQnNSK5kkhbWJ7/AN6+2Q9qEQUKXaIX
         xW7QnTL5aLuIYL/StG2rCvUPjNXQqV560XyLB2lmg58/aU0Sc/WxxRpFXXJLQEA+8R4J
         MhGticSqc0eBI8x1SRwDVIGiql2uXv3+VoFHpwwpQGqX6i6s1osLoJYe6LfdUxiC43wB
         nOJAXIBYBNnJ1q+N2VwZuyi0knX++VXkl7a2Kf2rZ6qvuL4xLyu3/75Jvwv/qxeQgL2+
         iT/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647800; x=1797252600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
        b=gYyXpBjBJQ/KNX68duL67fERfjiPMwPxWV8JoRUiViZLX8ag/aI4Cj6F/F3jJtbcMA
         Nx89+79LZETiq13xWUMbaQoavltS8UOXDUX+9Z+ZuO1R5nerGnZ/sbA6Ar6mfbuSlka/
         yV85lHL1idFjKPU3z2RM/42hUGsvCmA6/NpoBdYERxfDb4z0YNtgwKo/QcHrhRWw2URx
         UPq2UOw6r51iqQ3axVMcQGiMzKPw8w3/Jgl8raLSngtAcZYYfViPtNcJlgcxpfTGvEof
         Vv83yJaVOhVdiPooAq220JvpuEeIvibphswrWLlstqVmG5gTrZHt30Px5sZhFA54KABL
         EjSQ==
X-Forwarded-Encrypted: i=1; AL+hErECNsoorUVHEVS37Df1etRq8BrdzdCiHuWj0NigNNpPJW6H/dXI0uxlNb5Nn8GYmGLV7XtNfL6OG7eOO1EL8gHC@lists.infradead.org
X-Gm-Message-State: APuU4Z/EmGXjNTZdRIt8Y6wLMjEJF+Eumy1kv9gHMvAmhnrbPFddTBsA
	zLFcoO4JffAwTF4ssW/nV4O0L329HenxJ5f5Vb980DKBpdswEI9MrvJNYe/O6XIePQCKfrKQskr
	ULfSiRej6BEd2Oa146gjd1A+VDj/MEIR+tDGUKUAfc2nlcv57f61SM0CPxLZzcDQ/PkAMUGJjCM
	YOuQ==
X-Gm-Gg: AZFdTZcR7xYDQfn+4vVZ9abK/LibCXksd8b3xvpSuT0v3bfJvjvMAqCEkKP7ZxOvF7d
	0hUiVdYrRT72F5oxhCSYormm65FT9fZ9BRvWh62YQtTMzNT2OfuvZURywgJkU0t4P75+/h8JzvY
	p8oguoWmcsOefBeaaM6+4EIU0lccRiylDT3UKYZeHgW6w/tTkEeqnsMkoR5tjjJxVPJsD9jzyaP
	zIdlxDSKqvgwlglS/cB7TwzRHA292cXQzoX/ky2eNp+oFaidl/h12+epP4Xe2ot5eItE3WNhX7r
	Gss+RDBIJLDLI0sX1dX+QIqO4OPZYbAzAXKxPtb7fLNB/zhl6eKmtqyll5Ss/LdNvQZkGofTntq
	TK1QY0+8ibAT/X10ym88sf+mxL1iinUjSJp6gie/aPcffoozSkHowszcO9q7i0b+pxGUp4Q==
X-Received: by 2002:a05:622a:a6db:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e4601ae43mr137501111cf.2.1796647800332;
        Mon, 07 Dec 2026 04:50:00 -0800 (PST)
X-Received: by 2002:a05:622a:a6db:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e4601ae43mr137500571cf.2.1796647799904;
        Mon, 07 Dec 2026 04:49:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.49.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:59 -0800 (PST)
Message-ID: <4f5f5a29-31d1-487d-b5a7-b91e4a6e3402@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:49:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v28 09/10] arm64: dts: qcom: Add psci reboot-modes for
 monaco boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-9-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-9-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX/ySs+ZSt0x3X
 UwMqVyj+hVu2BSocIrb+Eb1lIE1WkNE6JIyIAxptNTisPHYTuSVcHKqMCmEgpl3gBaRYpMABh/s
 0FQk68G+MCdFaJWckacdoi+Rvj0ayl6C/AI6yDG9iu4EZvDU9howi8/b67cRcOUtyMqiVwgqZGs
 bBKmmU619Jj9yxG2w55xXm2i0LsMOeiiRtqYTW2Bz2OUJ05i2KdKXqR6/DIMP6XfW9/NSmu1//w
 gzehpmSoRDUQa/O9QXpPIyqqBb5T8GGb/aH8iaRGqxVqIDEWj217+gcs1XpAhp+Mzq90d9S/Nfo
 WV+Dgu/QkCgkE2BrHjQglKmg0Yz4NiYsgXPmW1ERhn+iqIb6/1baylyQ8k/kZp6K8F9hM44d+2J
 iErWUJ6cE0BGHyuszAgdFQhc9sq50R0oIeD4pT6LwzVJEJlfovYcW0jPrgIomhINw9iUmP88hLQ
 fPQvP0nhRmv8qswpdMA==
X-Proofpoint-ORIG-GUID: SfQQ7YlOKuFjMslpnL4LspyZzxH0XrkG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX6iVnAkgB9PI8
 gqfKDo9cmqxf8wJ6k9rAbE9O/uexwbOQLCII9DFzoxg0edPrWd+qWJEnETQuVu2FgmuY6FdNeyt
 0EXBEWiLYQooY9m9KPabN1GfgeqHSyk=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16ab79 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: SfQQ7YlOKuFjMslpnL4LspyZzxH0XrkG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_045003_157224_DC9151DD 
X-CRM114-Status: GOOD (  15.09  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for monaco-evk and
> qcs8300-ride for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

