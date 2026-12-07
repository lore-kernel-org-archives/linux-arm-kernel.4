Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39145606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qTih+KrS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3zHSQPw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXbDOmo3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=; b=qTih+KrSrDk6SJ
	C++f8oePVunkVRj5FDdxRltow0ijzRq8wjvo69D7qGKrcZXuR1J0xh/kcsxo1aDqXI98vZFW4OfC2
	syqqr235O4AzqYH0JLsJJLXzQQryKC02Mh6AUYYic0VPRJRIslc3ORlBaBJHOrOJJlJ62ucivVyuK
	Pkw7k//EuDdM5XDbbEHobEFspUQTdyAgGxMQhGALB7foArwGamxgGBnI3yJJNRWeVZq0BQ83si2cH
	5T/6tnmQSW1IuCE291WFBVhnURKy4+epuPDrgRy6bcF4TPoGqc7+0qdtqb8DWCmD2+AhbQ0PnjXA9
	Zext0cOsv22qaAiexQBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacph-00000006ky2-0kuz;
	Mon, 07 Dec 2026 17:49:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacpe-00000006kwM-46BJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:49:00 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVWdu062548
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 17:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=; b=E3zHSQPw7R27L1VG
	x+++mTvNuONo012TCIMsH0OvTkh+MjSTQmFjn9qbYKcNRmDNkiSBMIHPv+qfZn6n
	dyl+krukd7yHCaXGguWyULCzVhrOqhqKH2J6nBZM3HX7p2YjU4ocfIgIAHUBeqbu
	0/gvAKaXgQj50Y9wpiwa2GpmiZ4O9kZO7qAaN3Gk0Jn3yMJJfD979EOwEZ8bpdV7
	W1gbbo89FltX0OOdnqE0JChBZoG2WZqO9ICcELiQVzm/z7/SZZTJSZyv308HkxIG
	hzBxM3NNW3TldX2bfdgB37vfRgv2wuJ8Aj57r4GwBynDwn/De5Vz9tZbInfgy0sv
	0unScg==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh1unn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:48:58 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862ad1e3959so2390056a34.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665737; x=1797270537; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
        b=jXbDOmo3tk8eceRhd2Sd+nkd5k87JCHlEeDSm3Edz/j6y6uNjKuOvvyznTbRFlv2x6
         pYzJ5cuDE0M6gxrTEdU3Pa3yswkGD4RNGrXSxhToLrtwFixhwWw7rWDR+530yJdF3oAs
         u5uQpPGGm9fTQ4lKj3LjXMsb5K/JcWwtMzNp6fQbWFxoyO8bn0YyUhfTkaLbZXIL0l+5
         5yGA3zgCjD2LMyEpclzcKJUF9EaTdGM96n8AIOTeVFX8m/oVBavpjlTPT4thv25z1sqg
         R1PrE8oyAFk74x4xunc9oDNMT7Pp6rgDgKZeTvlKvyB66l2jy7V55hehJr3HNW2F4zLw
         QfJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665737; x=1797270537;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
        b=vrIlCLvD/tW2ME+FNKtscoYmJ63JjAaOqQrj8HrEngDzzOAuuwByxl8f8gLjsFslNs
         euSqpIv2vwNnYoPFB2cD3rSldRi3pA29OO37w0nvaH8qg/qAKMTofuJUmUHGKqxS0NMJ
         4FsRDP12997Br4bFcdP9o0I6TlbEMib6nR8Ni1x75aHsdWtciKcZ8i//+n9qTRr5MccY
         LFf8opRgTJIY6d/jyrzGz5z8Zem93s6SsCqwsQbasHXUZ3/XusGOQFj0fEpN7DJMJLqn
         D7vHSmmsrJmAzLd0BjEQ23qNyI2y+8GSXwzev+w+XSgA9vmPJqzBgtSmQKsuLa1Dl+5r
         TJwQ==
X-Forwarded-Encrypted: i=1; AL+hErEJsZ1KIZcD3kwWaE+WRQ7EJxLKyIu1eErHwtxk8/3m37niphZwQdnAbcbnapBCdbi3WTZLL6YFofOBnzRoTmqU@lists.infradead.org
X-Gm-Message-State: APuU4Z9LrAGn1XMz+esrlxRpap0aJfDfGBWhRJjrclvaYau9wcFEo0YW
	vjQ6BFwXOdkmcivF319TVE2E0S3mgOq9P5eEXdvA0vHCek44D4w4PkPakPg3N7QbU1x2N/mTi7i
	zpeNNjDOWpGhHFy4uJpfT3B2W2BF+N2XJcfkJ46ow8XyuFECubZz3lpMG/cpdNk2k21ruOQ04fE
	Ikbw==
X-Gm-Gg: AZFdTZf5+q+n6KeZb7uEc9xF6YXFQESSeMWmstxDv8CdrQ+cxxUxK7cwevngqC6M4vD
	XTmNy3Nbnw18K5VYIYM4Z1R0I4Pp6CR3PLzAjl0UDh89iCwcLlLZKtMo80dJcqC+i6PDTBjCdJB
	7T4TTiVUm9bwh7LaQFNjH/DRQcjP/9ccTsvY6K156YelNn0vABBin2OaEcJdwr9jPwLwR+YzjCa
	1zyZw48KwCNved/6Q1au+zpBJuLLqjfb98czdSiN+qbt/PKmswqumyayw//br8n6pd9gvjkGLA6
	Xg6JZfCtqBOph38AO+RDyqHhLYDJZvsYq5kzHbLb2abVhj451lWfjHU9bKOLiWcM9/2muEgfz/B
	LN1mgqU8rHEpu7rkQDxijb3yXy6Mb3PsiqnIqc22cLJNwY2y1sH/Pg4OidMJR+oc4IfIqv85a
X-Received: by 2002:a05:6820:a297:10b0:71b:e304:1cd5 with SMTP id 006d021491bc7-71bf22e9beamr5661954eaf.88.1796665737360;
        Mon, 07 Dec 2026 09:48:57 -0800 (PST)
X-Received: by 2002:a05:6820:a297:10b0:71b:e304:1cd5 with SMTP id 006d021491bc7-71bf22e9beamr5661926eaf.88.1796665736869;
        Mon, 07 Dec 2026 09:48:56 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ccbd5sm10580814eaf.5.2026.12.07.09.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:48:56 -0800 (PST)
Date: Mon, 7 Dec 2026 09:48:52 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 03/11] KVM: arm64: Dispatch stage-2 destruction by VM
 flavor
Message-ID: <20261207094852.00004788@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-4-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-4-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: EQvfNdA1kbYYTVviJ9bOJ1INYDX6576h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXzfZAQFVy1O1v
 QSxOvRpMCVbKqzw3ObjcI2rgMiHXJFfwWUIvWmsPMwTuapytR5vrKz/y4Y7pi3kzgjmMSxWbyDv
 OfyT0ivwgce9zYyH/Mo7Zu+VqvzmKbE=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16f18a cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=6sauSU7HKS4tPATi3bIA:9 a=CjuIK1q_8ugA:10
 a=EyFUmsFV_t8cxB2kMr4A:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX0lGHMR+fVEVI
 lyRKsgUoWROFzlINo4i3MIVOk3crtj1RlXcINrCqpLQAUh0dyKXp1XSQLEq4TSXDnafl40FoD3a
 RwpgWegshsYHTMWbz7mNi36Fn80MELTqGsJheS1CY9apcWr9kPKsFSa+Rxcc1MDKNMaONXHgH/2
 HcdDYvZGHZrep2MINzrjCKSq9PvTRt/Yo9+pjt+H4pWjZI8Tuv9/uv9nQMM4+YXJlR7pBRcSMZw
 M//CuetTU10Z429TU/CSISyiztpK0nTLGFSqiubfNFoqo0ddW4CdNcjuse9yBnHTY+vFdfqBZbd
 FIRKVlwurTsmKdBIfmlMNd8I4hWrnL4GN5tsa19eVQaharYQGC5SI8XubCE5NzH/YITt3skXKvb
 tKeZnYgo/sF+FJxqHADyfFCC/LoaTqYiqX/Oppu3u3hCJpMxwGD9aK/nC44O8eNFv3RUHvzRRMc
 isdK2mBqYXm8FQQKbsA==
X-Proofpoint-ORIG-GUID: EQvfNdA1kbYYTVviJ9bOJ1INYDX6576h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_094859_143450_A7D8507C 
X-CRM114-Status: GOOD (  11.82  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  4 Dec 2026 11:57:10 +0000
Steven Price <steven.price@arm.com> wrote:

> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
> 
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Signed-off-by: Steven Price <steven.price@arm.com>
Seems like a reasonable refactor to me.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

