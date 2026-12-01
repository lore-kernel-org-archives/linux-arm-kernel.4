Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E433606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WvyXJv4U;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Eu9mI2vS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H9R4VJvc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=taIqHeJHjC2B3QTdCEDH3fM48eFodqtAWZBqv/xmAAQ=; b=WvyXJv4UrPkPKMhhxoRRJ9xJZl
	91wAztF49lzXl4WXt64Ozsm2iAcrVoy07eOtiA2kwXI7KxySg/2UvY7F4YRFVuQar8G49ks72agQ6
	e+fHqQHzF1SZkRcMcoWme8AdOdwgy9LKzmgigP76RDkc2/alVKxH2IHwxfNOpchrhhJgSv/i4eLEE
	X4VqtKyE3+spy4R1+ILB+tQDhBSrQk1YnydJ5zblViZBLnIxFH1Dq2HoZJ8XJVvqg/5pE63lJWXhZ
	zVy7h3oK+OudzJuwJWqmQjbybOi5klEDd038B4xSnaI1ZpS1s4WG6W346GYnWymOcxDUwURWYTOB1
	nay1KLZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL6y-00000007OXc-2VcM;
	Tue, 01 Dec 2026 10:29:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL6u-00000007OUb-3dLc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:29:23 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAK73856967
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 10:29:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=taIqHeJHjC2B3QTdCEDH3fM4
	8eFodqtAWZBqv/xmAAQ=; b=Eu9mI2vSksTsFkLA4p56wkbvuCB2WU2M+M/bjNUj
	8cRiNeVLQLG4pvPhjyo6Z/OSHYRNtRXCAVfPuvIWkdd5S8hDvURbPZ157BfkHmJB
	XzGMYkRQ7oLj8jJr6Ow8Qn9bg6DAAntwz3lUQ4yuLyoFYXktykfaBfRhMerWqgwU
	8ixWS1k+RX2O6qy/b0PSXIZz3J15ssYQgq0oPPkwaJUcONlkDJFFDG721Dgr9uI5
	hGNhmduQlfx1zOtJHuKWS4Gf1z1Bo7bY7w7t8vnjlgKuw1U8b6q7IDIftdrtoYW0
	4t1Rj1wb4bpXi5ezFYlqM1Rwig6PG3hhuFU1G3H0friGRA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng0k54-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 10:29:19 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so12834252eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 02:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120959; x=1796725759; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=taIqHeJHjC2B3QTdCEDH3fM48eFodqtAWZBqv/xmAAQ=;
        b=H9R4VJvc76zxd4sQ9200cwNMxXbkpSWg51ng5Yo47if75TXKvM5NjHd8yxZM6I7Hjp
         S1xyuPiXskhumidqGz+axVnOV1AGSy2MxZ3ov//nLOh6mi4gZ0E8BZXUVStv2iOcRrEy
         BuqRP3MMgdnaC2cojzoJlETWtStGsOafJHaYWptfEiUiWl5nz8RQYba6NFzsBbLG7xz5
         9mfpLPBWapgSSbFiXApQiiF6+eQpDeD5fuHhU9qu1zMA7kNNXZLpwdjX9HCIDeYoCrjb
         4agn8/VWDqHU128GkkTeVJ4dRg5zajEfg1cg7inNlMrVlFp55lw85LS0vGwP06ZLiZEm
         yaRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120959; x=1796725759;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taIqHeJHjC2B3QTdCEDH3fM48eFodqtAWZBqv/xmAAQ=;
        b=hrV+7gX3vgLo3OgLCJkeAC9/A3mCXuCrhqQoW37ziEF8ow1ZqfozcVsdxYiPbETlKX
         +Kn4xBNWIl+ztCg+LOlaJwt9Wt7i9mmQvKWEXwG2mLO4yCv95USbg4RoD5/zK8V5m7mC
         P+/cwCq+/zpMOSs/k7QKD5vxb826KULIiD9dJgd4Ln1JxT552GuEjbsmPxpd36GSzw6e
         GEoysCUnXLlhmdmJKZRrli8CU0jcMGutFz/nlFU+krk5EAozNyTsJG6sSeoWhtvHLZek
         SbowEw8kziN1qFEQgF0dQ8s5cjvxIFod1HDmay9tQ/eC5BnOLfmAlCoDf/oo1JPN2JVn
         7kJw==
X-Forwarded-Encrypted: i=1; AL+hErGr1EH66jKj5U4CL/MQtDoKYfUtaT0OibZesRirnDSJwfdvTNdFq4reyIa1zKNtF/iEAehVJPGZZnioxE5EB7tU@lists.infradead.org
X-Gm-Message-State: APuU4Z+OWCaSo9scsPaTu3VWAH+Vref2JcWJwztw8VqIR7M5o40jJaIq
	gagtZILqNHr7s3sHHg/tvnMcbWD+3oZOrQGCeAPMq7HRGymZtK9BIQGRa+m52aPAVaD+JsT+iGW
	UC8CuEFZMU06qgoeT6VvtfH5x2GJ4CJyLzaGL/oSlXAfWlTzth3783w/Udox/s1ADFApr2xQV7o
	fFXA==
X-Gm-Gg: AZFdTZdM69w9mkOrLWrO6bVuAi2Luup3BepBqxkfJaGAqEsJupTWh2DI1eXebs7TZ0d
	gIO62e/pqMSVmpF8Cw2fKyR0TcKi6oKe0yo8zxNd+gUrKqwnCcyoqr5eJq6GQMu2uhBnphFxOkv
	/6pVQhUNx3PE1e4y2dpfv7uphS58TCP3SA3m28W2wHQ02f1a05QKyka9+HVKtL30niMY2JvuNof
	j0nCwZcL4HfCjZWpdr/0g28KSPbJnHaP4TN6HoZvkNcNGhG2WHao8ldmR2SPYH1+tkv6E0KCJZH
	NdcSomuMHK98RhpQ/g3hSVMZs3cYhiOvpNcXF/tsrDo8dH45qnCKUb1zlm1kgFk8sx8eHMFVBAO
	QDn0qTE13lbK2pujbuEYRCmE8saSEqonB85I9LZ4oP6Gzw7nRzu+KW7h6nluXZHVY3LbMkZPlyw
	gM/L4aEJ9zuSNHg0mUFg==
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr33020692eec.37.1796120958714;
        Tue, 01 Dec 2026 02:29:18 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr33020677eec.37.1796120958224;
        Tue, 01 Dec 2026 02:29:18 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm95925688eec.8.2026.12.01.02.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:29:17 -0800 (PST)
Date: Tue, 1 Dec 2026 02:29:15 -0800
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Will Deacon <will@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Nirmal Patel <nirmal.patel@linux.intel.com>,
        Jonathan Derrick <jonathan.derrick@linux.dev>,
        Frank Li <Frank.Li@nxp.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2] PCI: pciehp: Fix AB-BA deadlocks between
 reset_lock, pci_rescan_remove_lock and pci_slot_mutex
Message-ID: <aw6he+/Vplrh036p@hu-qianyu-lv.qualcomm.com>
References: <20261126-fix_deadlock_1126-v2-1-c0ed50bc7b04@oss.qualcomm.com>
 <awyT2eWWL12bLxcH@wunner.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awyT2eWWL12bLxcH@wunner.de>
X-Proofpoint-ORIG-GUID: lpIJ740OyWxzAdu3oOKn_gzznI-7Bea9
X-Proofpoint-GUID: lpIJ740OyWxzAdu3oOKn_gzznI-7Bea9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfX303p8esUnVfA
 /UY4VgvfxMv6RdKVAZJ1Zen34qbfIWqnDijvKu3yTM/dBcIXJZLbehCNkOl0cASHtonEF2sJ2mI
 OoY5WGvjlJge4HR17wXC94QszP6a8gqZkCW+dZpacrbxSvPbsBRAqY4xv3+6Kbg9TAWihvYhEOx
 7hYvHSQmTKoMzlv+p8ABB17eaoMqqA8dPE+cdgcUPey/O1oJwCuzRjnTLiIW06Usb31GLxqCgMD
 7jQhr5hewrpY9qn+bkwT2wbefqL0Zt97K/TwS6MzeH43k0K+6zyCXbD6p0tLNC2m6j9m0LbS7sd
 qutu8w58T+xi8Y4NerviXpVUbjK4ZQwK/WB1fxm2FYXQbGMACNIcAYdIrl4YHndkr96hIKIn6IE
 1UNdcyqogibZPp7pXL76+8rEYQ1OywybL7pCjFxOGMN8zsRJuEAntQNIMs97BVLQhApQKEKRw83
 cJfVExhoKuaOLbftpJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfXxq3PxTryEuDr
 G3ccaVysls4iqAkS//cr2dqdpT5P9jlH13S2FoUQbqQzcm558zI+HuyBFGZmO07Mkn43thrsD/G
 /sNDXfp0g1QAKi2wjNry9WlQNoYhlWM=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ea17f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=LjTsM69vYG4bKIzwk6QA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_022920_919717_964F41D0 
X-CRM114-Status: GOOD (  22.09  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 10:06:33PM +0100, Lukas Wunner wrote:
> On Thu, Nov 26, 2026 at 12:26:45AM -0800, Qiang Yu wrote:
> > Commit 5b3f7b7d062b ("PCI: pciehp: Avoid slot access during reset")
> > introduced ctrl->reset_lock to serialize a Secondary Bus Reset (SBR)
> > with the pciehp code paths that read the Link Active and Presence
> > Detect bits, both of which flap during an SBR.
> > 
> > pciehp_ist() holds reset_lock across the whole event handling,
> > including enumerating or de-enumerating the hotplugged devices. That
> > nests two PCI core locks inside reset_lock, each taken in the opposite
> > order by a concurrent SBR, causing two AB-BA deadlocks.
> 
> It looks like you're trying to fix two separate deadlocks in a single
> patch.  Can this be split in two patches?
>

Both deadlocks are fixed by the same hunk: in pciehp_configure_device()
and pciehp_unconfigure_device(), the up_read() / down_read_nested() pair
is moved so that it wraps the whole pci_lock_rescan_remove() section.
reset_lock then no longer nests pci_rescan_remove_lock or
pci_slot_mutex, which breaks both AB-BA chains at once.

What that hunk gives up is the serialization between a bridge reset and
bus scanning, which reset_lock used to provide.  The pci.c changes add
it back via pci_rescan_remove_lock, so they belong with the same hunk --
hence one patch.

> > A Root Port reset from link-down recovery takes them the other way
> > round, pci_rescan_remove_lock -> reset_lock (the boot path, via
> > pci_host_probe(), takes the same reverse order):
> > 
> >   qcom_pcie_global_irq_thread()
> >     pci_host_handle_link_down()
> >       pci_host_reset_root_port()
> >         pci_lock_rescan_remove()               # pci_rescan_remove_lock
> >         pci_bus_error_reset()
> >           pci_reset_bridge()
> >             pci_slot_reset()
> >               pci_reset_hotplug_slot()
> >                 pciehp_reset_slot()            # down_write(reset_lock)
> 
> Why is it necessary to lock rescan/remove for a reset?
> This looks wrong.  I suggest removing pci_lock_rescan_remove()
> from pci_host_reset_root_port().
>

It's needed because on qcom the reset goes through host->reset_root_port()
-> qcom_pcie_reset_root_port() which powers down the PHY, disables clocks
and regulators before re-training. So a concurrent bus scan would access
config space and lead to NOC error in that window.

- Qiang Yu

