Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEADC606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=seegFKt2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDxzNLsW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuaUStDv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JJXXc8RndugWJRVGlsITr+AYD6MpSJkID1Gbrhu3ZOU=; b=seegFKt2ryJL5J6gx3SwWHpy9s
	5lFJigio0bDVgeS8jNDVM7IlXclYjy+xXgem5FjRiJNc5nTgg1Z4OhRJQmTTHnSJfAU15aJPiUGKZ
	POoiu2a2bmTpFkxDqFEyCGBbvf1x1CC5d4HVSwVn3Pood58Llbs2NURe5zg8Mq+1Mr5nDrwedlQ14
	NKgrec1PyU+iIkE65hvqmtvD11r1cLxGP6u5MrxjRVeydWtR0xf8dHgVywKrbCG58SowrwvX7OJ2y
	BvIFO6VDVJGmvHMYgW55MPLtYIQ+FPShLVGrY8u3afrlouC/vsmxQWsDf/J62f51crgNBnn4ihTEE
	VdOkg/1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Cx-0000000Drjf-3Arx;
	Thu, 03 Dec 2026 08:30:27 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Cv-0000000Dric-3nlI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:30:27 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kadI1388679
	for <linux-arm-kernel@lists.infradead.org>; Thu, 3 Dec 2026 08:30:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JJXXc8RndugWJRVGlsITr+AY
	D6MpSJkID1Gbrhu3ZOU=; b=kDxzNLsWkD41P7DAMwICGREnAymq9c7UcIyPVSvv
	bRvCnPVQT3/5Z2npA5tkLkYkS4OfBMl/NC184f96d8lP7KY7C8dAJfYShFszSa43
	PV0/jhEWObBo28kUxe8JCGWPZQROXplCVx+UMwKCAn6xmPPNpJman9qX1zicgOb6
	1AxQtBPaYloiMsk3mpd3qWRhCiiGmFc4vsYJ/ldc+ZVYDvLSV8dQ0yLnlubxm/Ll
	6PyqIdZ1bkQXhptSdcwW+fGJdSoKZXI6y3YSfwepkM8wXl0GChhVuMEnga3E8j+V
	5ghum5OGnO4DdwN0EKHfCR4ztO6HzprOiWD0hqsAsdrD7A==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28d8q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 08:30:24 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4c7f887ac6bso23798983b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 00:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796286624; x=1796891424; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JJXXc8RndugWJRVGlsITr+AYD6MpSJkID1Gbrhu3ZOU=;
        b=YuaUStDvY/NSCSsrottGP3zoHhnpINkFPXyc7fKzOH8ckX0uf42sygi78MS8aI+nBS
         833fU7c3+XVz0mOL9wqRMiBy5yB7cJ17KgljnNHLBaBXvlh4hyXPBxLUr3797rvsLQzD
         ig9MfMnYa5ddFPhvtI5aK5yFoRlcl+iEUcfmz7u9XCZw3FJ1Itv1fs5NMIRW5+kNl+H0
         zcs26SqQOinRaJ7ihCsSbMglkZ+bb5mdJZCpbmjq1WW24KCVHrAEy4XO0xKyoJHNUAbm
         Sp5J1M42vVDS+VY0q9AiwQyGcapuAAu091/Mtzd4udx+7WREapB8pHomKY3nq27cs/Rg
         9zMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286624; x=1796891424;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJXXc8RndugWJRVGlsITr+AYD6MpSJkID1Gbrhu3ZOU=;
        b=iHgVW3HloZnI2UQFDiIXGtZpKpyMTLBHDa05D5JBSIIhGNHDv1XH+evvaIo3oEZqrb
         9NMqZOIwoY/J/rek5ZgMUx9Qg/xCIHyZrRmbYjKoUkPf4dlZBqDnn1IPFXwrBGgOPJpY
         XzJ5RzWQn7Nt11sncT2E2zuW2SFFOeVgmFeS/UA8ft81T0gw32gVEtBu+EHNeAAULNW/
         A3uFsrWLRKplGS7t8xrR0/7jz9+PBbPQOCuWpCp+KAltje8lhY6unErJMAhlnEKiculh
         pYIa4wa9J2bpyKdGz9bpREN4iniR6HgASOtCnECtqjRfVIS+scd42uwHgmwhpNfwMifD
         /R8Q==
X-Forwarded-Encrypted: i=1; AL+hErEPvrZTWCY1dif/P1G3DqZBwlPudE0PD/ULB1UYPXTmVO413O1Aprbzh1rRdKbY21ImFOL/BIfU8zmaGhEliJ58@lists.infradead.org
X-Gm-Message-State: APuU4Z9t52uBc+N/MS441FW6X8mIxLlXb4ymNKw5WZ4ZBJ3V1jNNdvTU
	oCwCd+LwyOLiUISllUOyzXQTo+ErnY7ehcuo+ycUbK4qnE6PcrS+IM4SjFow0B8xHfVj+Zzh0wk
	gIy6wx0tC+GO0/7JHT7mn3mmAuOYT+yWi/sidULvfiF7CFJ8wJW9NuqS8E/TBrmP1QJcJiaSV1U
	uH2A==
X-Gm-Gg: AZFdTZf1sAUMIRAjQ0tm9EsOJjIDMP3lbbAzhltpei0NZDKJFG2JnaPpCG5bC1XNOIT
	xb0m2F9SoscnXJqCL+jkGlWJhi/oxmxqg4IITQJtOxiQYMgKKeZSyNiSTDweW0Kf4k01cZqGABY
	p9yScnDx2oweW9a18eM5wAWUOkD6rCSgeVjSXSRUoM7d5IhczC29MkEp2Es6Qq+AthjoKtmNthw
	2vz2hitqU2kSpWL8eCh4ospuCWvo1EK6iSLQ5OD5SJ0IZq3EeAMHHVkL7duexVgMqpVzy9kL+tr
	D7TFgq0Xl/jvRFxrnYfzt+TOr8KgFnrPxs+7paDwQP0dKJ95xj7GDS3Ve6RTMC9qSrLP4XUp3xX
	27GaAB8qx4bOOZdg3toLnHDRv4I8KL7tlA+cB3/+4xZkoCm1+/RoDf6Uh2ouVxHj9QxyoVAu1dn
	ad1aj08QM5oiaE2PoYtbo=
X-Received: by 2002:a05:6808:13d5:b0:572:dc48:b773 with SMTP id 5614622812f47-57a06b1d9bamr47247286b6e.1.1796286623563;
        Thu, 03 Dec 2026 00:30:23 -0800 (PST)
X-Received: by 2002:a05:6808:13d5:b0:572:dc48:b773 with SMTP id 5614622812f47-57a06b1d9bamr47247256b6e.1.1796286623098;
        Thu, 03 Dec 2026 00:30:23 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5ebdc0bbsm36179858fac.6.2026.12.03.00.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:30:22 -0800 (PST)
Date: Thu, 3 Dec 2026 00:30:19 -0800
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Will Deacon <will@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof Wilczy??ski <kwilczynski@kernel.org>,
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
Message-ID: <axEomzqXTJyUjwQ0@hu-qianyu-lv.qualcomm.com>
References: <20261126-fix_deadlock_1126-v2-1-c0ed50bc7b04@oss.qualcomm.com>
 <awyT2eWWL12bLxcH@wunner.de>
 <aw6he+/Vplrh036p@hu-qianyu-lv.qualcomm.com>
 <aw6ugQV7LFWBq3cw@wunner.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw6ugQV7LFWBq3cw@wunner.de>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfXwLwPCtT8b0Jh
 jMM/EDHSXoB1KI/NYNyc78or0PQjIegtXDyCpf7nvep7YWQDgmCWPasd5Zl4Qr2ExmbJj/6rlaq
 k0M4+sWKaq5SG3XlcM2gzpCrMpX9i2SgXrsxnUMK6LKJx7IeeKheeCYFr/7Z4O17RApTFN5GwxO
 4ch3HQ0ZdMRtQZWvlIsJzgPX/1Akbnb/0g77cDOle4A52LGxql1gw63A8PsBHielgL4HSCV4w+d
 58I27ge0mzY9sQcu7XK4LraIiA4WQ+52zCKhO3VBfSLrNjMkIdyo4whQv6Kq/+M075Z5XkA3wEX
 P04ziZqkXHeLjfY3ZRElF5ugQl+l7JySj/XhqSAr5nBoJX344/r0wdgnhQiw4EaZfASRm/Fi4iu
 4FDpVHQ5aRCUn+YbKjJhLMF9bZfvSkWHrqBPbR8n12yfKPPyj97ms/Uk4TpiUW0pTIARn3c5ubh
 f7eT6GxsFJhoVxXDyTQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX4man/s16JjE9
 cQiAKViLbT2MWTaKSOcUXpiyYJ9jqiOzeouOC2ECUcfGuKDLd0KXG8Kpvn9gYf8tiBm9dzSf4ti
 Afqf2SAzWMcvYwa5m+QYdq1FYFmOJq4=
X-Proofpoint-ORIG-GUID: vFmHgeoQmxeKVc8QmUf2nDoUq5i0VKZ1
X-Proofpoint-GUID: vFmHgeoQmxeKVc8QmUf2nDoUq5i0VKZ1
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1128a0 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=CfMk25AW4iCBKnjFhjIA:9 a=CjuIK1q_8ugA:10 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_003025_970786_73FCD3F3 
X-CRM114-Status: GOOD (  27.03  )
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

On Tue, Dec 01, 2026 at 12:24:49PM +0100, Lukas Wunner wrote:
> On Tue, Dec 01, 2026 at 02:29:15AM -0800, Qiang Yu wrote:
> > On Sun, Nov 29, 2026 at 10:06:33PM +0100, Lukas Wunner wrote:
> > > On Thu, Nov 26, 2026 at 12:26:45AM -0800, Qiang Yu wrote:
> > > > A Root Port reset from link-down recovery takes them the other way
> > > > round, pci_rescan_remove_lock -> reset_lock (the boot path, via
> > > > pci_host_probe(), takes the same reverse order):
> > > > 
> > > >   qcom_pcie_global_irq_thread()
> > > >     pci_host_handle_link_down()
> > > >       pci_host_reset_root_port()
> > > >         pci_lock_rescan_remove()               # pci_rescan_remove_lock
> > > >         pci_bus_error_reset()
> > > >           pci_reset_bridge()
> > > >             pci_slot_reset()
> > > >               pci_reset_hotplug_slot()
> > > >                 pciehp_reset_slot()            # down_write(reset_lock)
> > > 
> > > Why is it necessary to lock rescan/remove for a reset?
> > > This looks wrong.  I suggest removing pci_lock_rescan_remove()
> > > from pci_host_reset_root_port().
> > 
> > It's needed because on qcom the reset goes through host->reset_root_port()
> > -> qcom_pcie_reset_root_port() which powers down the PHY, disables clocks
> > and regulators before re-training. So a concurrent bus scan would access
> > config space and lead to NOC error in that window.
> 
> Doesn't that apply to *any* access to the devices during reset?
> Why prevent a bus scan specifically?
>
It does apply to any access, and I'm not claiming a bus scan is special.
The point is that the other accesses are already accounted for and a bus
scan isn't.

For AER and link-down recovery, drivers are asked to quiesce MMIO via the
error_detected callback before the reset. After a hotplug removal, pciehp
marks the devices disconnected and config space access is short-circuited
in pci_{read,write}_config_*().

We obviously can't defend against arbitrary accesses -- userspace poking
config space or an MMIO mapping directly, say.  But every legitimate
in-kernel access during a reset should be covered one way or another, and
a bus scan currently isn't.  If there are others, I'd say they want fixing
too.

> If this is Qualcomm-specific, why is it in a generic helper?
>
The race isn't qcom-specific, the severity is.  qcom's .reset_root_port()
is just an alternative way of resetting the link and is reached from the
generic pcibios_reset_secondary_bus(). A plain SBR racing a bus scan
leaves the device mis-enumerated; the same race on qcom takes the
controller's clocks and regulators away mid-scan.

> If the Root Port is hotplug-capable, pciehp is prevented from
> de-enumeration and re-enumeration by the mechanism introduced by
> 2af781a9edc4, so why acquire an extra lock to prevent the same thing?
>

I don't think it prevents the same thing.  2af781a9edc4 filters the
spurious hotplug events that an SBR causes, it doesn't stop an SBR from
happening in the middle of pci_scan_slot() or pci_bus_add_devices().

What stops the SBR there is pciehp_reset_slot() blocking on
down_write(reset_lock) -- which is what 5b3f7b7d062b introduced reset_lock
for.

> I assume the NOC error causes an NMI?  Shouldn't the NMI handler catch
> that and handle it gracefully?
>
This NOC error always ends in a crash.

- Qiang Yu

