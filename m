Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C867606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rmIk2EU4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xeua8JDz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hSJFi21T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=; b=rmIk2EU4S9/L70
	5xO+hIXR6GwwBZyW1s4syEuyEl6tvOsRMu1TiRn2G8zGeRH5lKB5EArX0hq7rLEWFOQtW7+87WfFK
	qwagHzoXh+XVc6aCpLGgH540dIIN/TNM7VDLF5KGt7rxvWb4OXPJwIlhUINtOSHVM5rjHpTdfy6+m
	HX+Ek6eyg8R2TF6pTznnQ6WONkCml4VABxRXJG/QrL9bSTxA6UURxfKq6MytCKTXGb+AlaPoLWZHj
	aDKr4e7UuAldWjZVviBE5C/7YK9E37tPY7NgC0NaZtFt5xYPC9fYjggzRINz0YWnW1X+TvOwCbtB0
	ZGDHFU3sd/YTOmMoAV4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3LK-000000076mD-3xzA;
	Mon, 14 Dec 2026 10:31:42 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3LH-000000076lj-3a68
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:31:41 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VCcC2832227
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:31:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=; b=Xeua8JDzWAXAvJ25
	Tk7oJrwOl3BVT2vJj2Gw2OpEsv8OSFW4XQQf7rsh2kDjr05VcvLUHOxQ4KefQrZ/
	KL14lVODwO1ITeGf+O+4GGVbDke7MKuEp1PGTpY6g1aMGB8APOM7901XHI6ZqUpV
	VwWQfQNh777RXQQQto7TgNHeA3IDZGhku8hFqeVg/QeutcjNAYQOgX933PHACGUx
	LDsIC1/S4LLyjfOYYQNxlrIr7ZJll8m/a5OUL4si2IRX/PsVabOZ+cmmFYbg6cgx
	G3XQxrvrljvfm3DfLOxdS1ZMORCJkTW/fnGV7HyUhEri+cd6icK4vNL+0nSsn4rb
	AmLNpA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrnhg4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:31:38 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso3808227b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244297; x=1797849097; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=;
        b=hSJFi21TQQ3BuA1CFhyt8jrnD8DrfRWa1kDb6urZitjMELQ/HeYQYbbWQK6DzzLsAC
         fZp2o2akmGw0MXxXyp6mp5A4JmNiSCSR3FmXBTmt05QQ54Ywnj+62+5wkb5lbjwCHaEQ
         OxrCvEDBkzQGwgiISB1v6iXKhvaUsFIWeHV5JUP6fVKJ90puTHJ6Rid/veXFIfyfMyy9
         jv90zPusPqj53CCHguhgONP9VkoRdAQ+GwRA6q7rRoFUx5zPPrguJcDiTbNCZb75G4WZ
         C66OBr8xu7w4QZSOStXaHxmfJbD0+M+0/E3yRXHEndlCJo+N6yKJmHxMZwZHLQRBlR3N
         0wcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244297; x=1797849097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=;
        b=Vp4Ktj3I0EWQkjLc5wX5PXrhpcEd0XHWacr3lUctaMLNyVSTPADR7/PsM0wIgUJHxT
         DiPJA9eNs+a3ymtHNZX+Lwnlloe8p+tqSUlrzJjoDnfa9iGMfr8JFxe5UGbFu5oPj7w7
         K4sRCf2mK/wY4GPuH84+I5R+dc7QnTWwIudeC2RUySADV2ZP3em+v/FsoV6ga/gbQ5AM
         i2vqbji8a8SCpBDAvBBDFtHRPwXq+er1DV5loqmZM8jIRIaN7MPQZbOZGnHw/jMUz8K0
         AoFKQ2ul0AIo7yD9RHDtSBnMrnFqgZiIJVdbCEt3HO0PKUqpu8Dufi/KeYBURwNRJbEq
         /bAA==
X-Forwarded-Encrypted: i=1; AL+hErElkL1u3HwE7RvgDeBADc+ZieI/R7oY86+8HG3t9yDByjpKl0jRg6ee6zgCjkL+1JBTz15tkoN6d+mPzuCc2nLd@lists.infradead.org
X-Gm-Message-State: AB4q+uFt79vdV5QeVbnYGbaE7Iqr6zEjs37yHVsBbuAHKuLc6L9m+Vye
	w3trfPxUcDpuvJwCQgxYpUet5+x+qEEgoZNn62fU5kwlz/K53BO6Wab9DHBd83EVdYU+27Su5mJ
	KyIYj+HnrGFoK8IVt8TpSMdV8QRH1RJSONRreiS3yCp6a3Ogy47NTldtSm3W2BRa22bnJR/aVuT
	cr0A==
X-Gm-Gg: AZFdTZel4HDRKjwIPCu5e5cIU3D/G2E3ttfUSygHDIWbEKqJjR8IvNSJ0NeIpjjkT56
	EXW+nE+0vbD31qQOSwMTjJws/Av+NvOrtvfPrU5avcsQEOfAih2LZFW+ZbF6nCxRIWdCtZFyGDd
	U2i2eTT7049enPnrL8L4xNChSTNM5mUDpl2UxNNPN3iczb6PsyBxAtlvJGCCHLyR8ceaNNGVio3
	FgppsRzqGHGX4VSxxv/nkxd7SYtJawNNr44gKmknc1YysKz06FUw6fTvMNt0GDB584Pz8VGUMXt
	8NAg7jy4+GEepxrHv30g6esgzO+0p1pNOikvuPBhgteZpCeYdpkVM+Q+zMqBPn5PiyLlI4TL2EL
	9Vl2yW50tO1ZkhANDwEDz3QI4Beb2AXo97JrDj+hdZWUmTaPIhF8jGg6uHdK/4VOWcJtbL2l2gk
	EYU4sp
X-Received: by 2002:a05:6a00:94e3:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8e9eafa0101mr4005772b3a.34.1797244297177;
        Mon, 14 Dec 2026 02:31:37 -0800 (PST)
X-Received: by 2002:a05:6a00:94e3:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8e9eafa0101mr4005730b3a.34.1797244296722;
        Mon, 14 Dec 2026 02:31:36 -0800 (PST)
Received: from [192.168.0.4] ([49.207.196.207])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff558sm3256152b3a.4.2026.12.14.02.31.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:31:36 -0800 (PST)
Message-ID: <f43b2bd4-bddb-42d4-9a58-56d02063353b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:01:26 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/11] KVM: arm64: CCA: Prepare Realm memory management
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
        kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
        Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun <alpergun@google.com>,
        "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>,
        Emi Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju <enju.kohei@fujitsu.com>, lokanadha.r@oss.qualcomm.com,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261210110722.31693-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXziiN8LglQymp
 D1l7cvDlI8AT8qzGmc09/Uv9H882PAsJqUmbQXszbJ5pT2SimmLjBqQIRsUXiQJMGPonjS7zIcP
 5if79MFfNZEd5C9tjrOZdBsVpwZXJ8PEH46fWwZVnd8PYkaGXK7vUAqPIcns0No/oCZZKoG/dJQ
 Kf7JS/Tvh+jXd2A5YoHwC/jKKsJWdqfuXQVGHbpJnlUWGmf1AW4u/hRpuKkEesAPQQRAdJZbs04
 p+ZpxSo9UAMsj6nLYbvJyiOpSIxEWdTmr0fUHX5nTyJIuxvxSrHVoVoefrefFeD1aYTz/epyByt
 PkoT/i+dS5XO7pZrA0jv9frnd2YoUNc7EVfzBdCFbiEKW45uz0pM6jNShhc4kOjwXVzeU/WfzPK
 mCbDIiTzizEW3HaFgsqDkhNhpAkB4SrUEhfeqjjUbdw2dTldImtMGSdSv1ztXcOkWJCp+IROAoz
 rZJB+c/lXl0BCc/nB6Q==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1fc58a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=a2z+93w7uOJ5+kG0VH0VwQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=Lp_qtGzt7wxX6MAZbs8A:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: wB0Iv-NzwuQdBpbTDN6A5BSz3SbvZxpy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX4nQrs3x/pqAF
 ajCV75iqAUwG+09iXakYrfgFZ4Nn5zf3Gbt77hu9Xyj7uR+3LoiRIj9HvGhMyqhjuTgGYuH1NUy
 NSQ6QW+iNeGXUzanN76d9kpEeOJhUG8=
X-Proofpoint-ORIG-GUID: wB0Iv-NzwuQdBpbTDN6A5BSz3SbvZxpy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_023140_046628_B47CCEEF 
X-CRM114-Status: GOOD (  17.04  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steven,
On 10-12-2026 16:37, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Although the changes are relatively minor this time, I
> haven't kept the Tested-by tags as I'd appreciate it if you could double
> check everything still works.
> 
> The patches introduce internal Realm VM state, prepare Realm stage-2
> setup and teardown, and provide RTT mapping and invalidation helpers.
> Realm memslots are restricted to the lower half of the IPA space because
> the protected and shared halves alias each other. The final patch
> connects the helpers to KVM's stage-2 MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.

[snip]

We tested the v7 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.

[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v7/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag: cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek

