Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8796A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VqxJbTH5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTeRkpnG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WySilI/q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=; b=VqxJbTH5xajEf3
	gS9h/j6QYcBAnIgWEofqxhVBwKnvF/cjGlnNeY2/4Dkwnp+WtGi/rZAHg0qyzp6QSOvo4MPwq/n5p
	sKWjjTqA2khtr9OF6/ZZGbF7ce9NRypHg+AYTRqUE1dpIYeHtlDCoaxjTfTBGJzGiC3OWxtLzt+AP
	YcbifC/F4y5tmvXP9WGjy4/6K9NwDGadDs9YBAfGjRlBR/jzhSLAMVGRh3tOa3r0XVaSYyLbE5WIT
	36E0ad9Ea6abnaJ6xUw529jCv8ZnbSNcG+k9XIqAiPbsyCAzINXgwrSz7tPhMRnnDYlx2bjPhqlZw
	/Xpmns19dcqL1tIys6IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafNt-00000007Ei2-1YJ3;
	Mon, 07 Dec 2026 20:32:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafNq-00000007EhT-0rYl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:32:27 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVTSp4050716
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 20:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=; b=VTeRkpnGK2Aqqwp2
	OXSHPFoQoNSFgw5EFXdqhWmvlGSAh1W3hKybPyJ5dOrzNfUoEuoQqGVJQbOrhibl
	lzEUBhkgTvuVJ1Y0vC27vNCKdu64cEUUR22MqnpnHgWvUQLBtdO56gXMjgSssudi
	bWEMkmQgnWCSf9YufRWanEtj8Cq5kcQy+NbqF+7P+YB4RPVEK+ElHDM8uLsjkMPM
	Znuv1xwf1HfA4y7facr+vOVPvFe/lx7WLx1ilBJtmMWbWd+Weu6nMVxSsQkGrCDa
	ADBJLJY7CRn2d3gN8EH2D+sYQInZZduOauhyayuY+ZbMxmb8Vv9Wu/uqD5PfRt+O
	r+fGyA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf42f9x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 20:32:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b45655b428so5295808a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796675545; x=1797280345; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=;
        b=WySilI/qq+evFzxvEBjwP+QcXUG0coM/E5HW3jgboSGnm/V2tjFVSdH4ijLPgCqBey
         MAxIZq+LT8XkD1mM0/+AydnqbVwNGT5GzqBhd0pquZ2bFzCRWRXtNhDvh1H8SmftfXk8
         oJFj/n9tftLHRWTaojiWUdWc6iZnKsgrhtyQVDcy66JihhyTCMGH8r10qUB+hlI3mvlf
         S3LsuAZhesnbOKzeEWT6FhtlLsCaK/+eVuhZ9uiBWN3X0y4ooKvvrtdYVDMw+5fNBieg
         r6Rpejbn+sWIVx5u4eoGd5+iG/VNgRVDFk5dEec6P75YXb6cfLBDlgKhYfznA20HB0hl
         gG5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675545; x=1797280345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=;
        b=M7MlMYXlSJsEwXuUo6TyG3dxIHeJIaNIJfBsWIQgoPKlbYJqNLDVcGnJ1oyQmcOhvG
         MnNTfhInzQiVGc7aTKteOwYeO3QMWMil7ixvNK8e8CXiX9hsNwSC7AFJdrlkRQmQmLu+
         s8pbrGBUFlQgb9mBzPzsk+gt6Z0VsvO3s/GNKQgqEeCZU83q2oRUtwfQKbG1NH9dIAk7
         lNnbY25WJbC0eya7G/XNP+SaN0/zVlLDZXaNZRdUpQU9rTrTTAX9LTxwcwIgfhopTBut
         Uxy+NsD15XWniHuKXlHJdWP0EjPQM3njUtJkt7RfDFEPn9AjP3/+lTSwujgZZyz3eZSw
         UW6g==
X-Forwarded-Encrypted: i=1; AL+hErFQ3I5i4tj0rq8raCmxHe5oYudUDeLN2X72zf2exmNAmFcGmh+cdYo5JlaTxlAllkg5vpNgM8Mby+yKX6IGhJBv@lists.infradead.org
X-Gm-Message-State: AB4q+uEtsy6+BWVVsCCtahJUc99TgGH15Tun/8bcElqsfyRs4urawKfe
	Guj1omgPW1/EuskYRNRZ6au4ckSbOz8UchCKKF3aLu9GzJ/aPo+N9pbaeY+rWRAjDtaye5Nzg/f
	KAqlTZ4dVdYR53Okpx8jGrLASuAOnmE0xu7dsxBP5KtVj0egMg50VWRvAqzLNEJ+euGYC67DaPA
	qHHQ==
X-Gm-Gg: AZFdTZeIM0VQxVSDn5eVmFk0a21NazVPoFFYYFjrsPH/jq4mn55kMW/WkJAL+I82p76
	Je8/4m0rp4PzFDMV+rUxSMxWAXj9NjKreF+NGyK2rbgxZCsi4w22bb8C5AiVrKveft26/D+JxMh
	plO+K1KmgKbwb12O8RZcwBCHW3zVnSAjdyFfKAAWAHvmMmFM+73v2pa9d/s1GSjEfX3DYPRiKVf
	w+cA8nnH0AMpBlR/0wueZAHswyqEJGbGrr4PfgdfdXXboI/2+5wpLusNthUT+XCuHzEB7T17giG
	RRVbjYRUUcvHQ6rRLASW10UmJXM1QoyZeK68jF2uIp+qlyejmTuwcIFIDob+SC0d6E9kiPb6Apm
	JjGDe9//34cdJrw+udC/rPYY9kR9ckMgY/2sEAo1kgek5luQiyJAuK7Lh1AiVkc9cyyvF9XBr9T
	EeXg==
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr11431461a91.5.1796675544665;
        Mon, 07 Dec 2026 12:32:24 -0800 (PST)
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr11431446a91.5.1796675544177;
        Mon, 07 Dec 2026 12:32:24 -0800 (PST)
Received: from [192.168.0.2] ([183.83.138.158])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd540d9sm756530a91.15.2026.12.07.12.32.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:32:23 -0800 (PST)
Message-ID: <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 02:02:19 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
To: Marc Zyngier <maz@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <86cxzr1coz.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: HRkVKVoimtSopWSEbsto5qiaRZfnuvLd
X-Proofpoint-GUID: HRkVKVoimtSopWSEbsto5qiaRZfnuvLd
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b1717d9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=wmAobgfnpG+IN+BnlS451Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=UpWSYu3nlW_ZY2jd_lsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MSBTYWx0ZWRfX/W9lE3HO8DgR
 tvT0jrI1dPIDbm0rYbHR2pKtw8ZCZ04LnXasinAwLghY//NejNdAMYsS0Vu0XN8UmG25E6+ZcOC
 dkok7HOq67jAmHA0V5bc0o9wEsnNEKQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MSBTYWx0ZWRfX2pr52ueOkSn0
 0dsc46U3CXnQgxBm7or1SJCsE7c+wDjjeJsEOD6UlvFtuvkL+1oXNjNLIiNBza0PUV51Cv+PoDM
 rXOK2V1CBHGgeOv7nl8PgILO+nIwRJ20/c7CU1WcshtY+3XKGdfaFb0mPFDoZ/LTNA2db4hawY8
 d9lAwK9Mh+42GUwx2tKBoYZpEbxt/VM17f/0m+5O1CaM5rQxOX39cP9kl8Umkq9RZxmwlMJJRpR
 HxFjThv2WYE0x2ddF5EDAwulFXN1t13mc4cQX9C+uJqr0DgDZP2ZyBgnnUYr4lm0XzLTwxUy1sg
 tZM6jxADUWHSt8nD3Q8JyUPLW2yReT5XvjczVg2SOgs8MQoGpqB4luu/F51QmcvdQ6+Eau69NM2
 bCVJzni1OtYNTE8TQqSBmrug6M5FtXJ5mmjKDc37JJEGUwECJfD4q0xIqC1myr3pxKuYfS9rOwp
 UmcneHg3gxoGy8ZLC2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1011 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_123226_252987_32C96B4F 
X-CRM114-Status: GOOD (  26.41  )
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

On 22-04-2026 16:31, Marc Zyngier wrote:
> On Sun, 12 Apr 2026 18:04:36 +0100,
> Sudeep Holla <sudeep.holla@kernel.org> wrote:
>>
>> Hi all,
>>
>> This series wires FF-A notification interrupts up through DT using the
>> standard interrupts property on the arm,ffa node and adds the
>> required GICv3 and binding support for secure-donated non-secure SGIs.
>>
>> This has been long pending after the discussions here[1][2]. I have been
>> waiting for some ACPI story to shape up for almost an year now, but no
>> progress there. So posting this for now to start discussion on the approach
>> taken here instead of waiting for another year to sort out ACPI 😉.
>>
>> It:
>>
>> - documents secure-donated NS SGIs in the GIC DT binding
>> - teaches the GICv3 driver to accept and map those SGIs
>> - adds a DT binding for the arm,ffa firmware node
>> - updates the FF-A driver to use the arm,ffa node interrupt instead of
>>   synthesizing its own GIC mapping
>> - adds an FVP DT node using SGI 8 as the FF-A notification interrupt
>>
>> The FF-A DT lookup expects a single interrupt entry, verifies that it is
>> a per-CPU interrupt via the reported affinity mask, and cross-checks the
>> resolved Linux IRQ hwirq against the interrupt ID returned by
>> FFA_FEATURES.

I would like to reinitiate this discussion on supporting FFA
notification atleast on the Qualcomm platforms where this feature is
prerequisite for multiple upcoming features like qcomtee doorbell etc.

> 
> I haven't looked at this in any detail, but these are the additional
> issues someone needs to address:
> 
> - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
>   brave new world, so FFA needs to find new ways to signal interrupts.

There are atleast few Qualcomm platforms which are implementing GIC v3.

> 
> - FFA doesn't necessarily live in secure world, and could be
>   implemented by a hypervisor. In the context of a single security
>   domain machine (that's what a VM is), the guest *owns* all SGIs. So
>   there is absolutely nothing to donate, and this doesn't work. FFA
>   also needs fixing here.
> 
> - All of the above should work with the other firmware description
>   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
>   on these machines? If not, it should be made explicit.
> 
> Overall, it only indicates that FFA should behave as a device, and
> use interrupts that are valid for a device.
Any recommendation to proceed?
I am willing to pursue this effort further.

-- 
Regards
Kuldeep


