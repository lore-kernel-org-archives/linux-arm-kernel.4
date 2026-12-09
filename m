Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA16606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PDI2sGuV;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jVz9hSb5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XiyGgubzqCkZCZ4PcmFInKln8H6UpcXeFeq+pNAhreg=; b=PDI2sGuVMoswP1
	huqRRFBbT6f+3a4gSmZSE7gRAKAn4qQMaE+n4mcnmj9LZ4sGCd5jGhozWoCINORMZQ1GRe2RLPQF4
	0z2A8r00/pq9wfB1kF2FgrwpAYCgmaPYE9JoiXT6dP3PmvPkBSlv3MgalZzAX2ohovNeE/vYGcMWN
	QNyv+XGxpg9xfSfS/vjGfxjfkm9PIVMONHnwdqvPzUvepbac4UMjmdyt6SxgQUUC4azvAXZtKRyP5
	N+8Ai1q5PkQwEW8omMShi/UZjlRBmLlWiPCS4Ewn+Xn6xLqU0Wv1Ul7EQfqdnitEELF2YkGMyqW6Q
	/Gc1oifSwWzO4SOWobhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaY-0000000CGNh-2dKl;
	Wed, 09 Dec 2026 14:24:10 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaM-0000000CGCp-1QCA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:23:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796826238;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XiyGgubzqCkZCZ4PcmFInKln8H6UpcXeFeq+pNAhreg=;
	b=jVz9hSb5TPyI+/HmG3/C0oFSt9byKLaJoPRyXvV2UwqSFC1kkLQTjFEEHGpovTmqMGbDil
	bzJQSyXEpH9E/qM5WTgfYb+Chd1ItlSv7Eto4kGF0OE6mFAn6VLwG+P6ZlrdltfUm3X0Sv
	vMj1hdWE2WOguWIkeeyuGWKv1ot3fPQ=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-115-ANChVz_2M9un7OJ8fhUMdg-1; Wed, 9 Dec 2026 14:23:56 +0000
X-MC-Unique: ANChVz_2M9un7OJ8fhUMdg-1
X-Mimecast-MFC-AGG-ID: ANChVz_2M9un7OJ8fhUMdg_1796826235
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso8643595e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:23:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826235; x=1797431035;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XiyGgubzqCkZCZ4PcmFInKln8H6UpcXeFeq+pNAhreg=;
        b=Q0h+WuVFZvdpf8jA47vnZdvVMsyYAhOoCmsXpzDKPnuwN/FKV/A/pEwAuQxLNS6kn1
         2xfoHYWlbMqG2fcMuzb5kcxJr+y9NpBqsYwU0MqYpvHe8WW3dTQbT8vay/IAdyIJvURA
         IBEvclCop61hpuHbubkEQExIafC+gkHp3Sjj8ATgwW59TXsT7bXLDn70MZHN0oOrAoKn
         Z0FTd8tNHOrmr6uVfV6fJmHyvobopsZ79EFTXx+mxzjD38bXUjJRikEGMqgQrVN/EPQb
         9vQf8EaSqqlE4zuITr6JCXJS2YeCxELManS76vEPrI/5ErdblAxghhcGZ8npJtzxu3H8
         +uQQ==
X-Forwarded-Encrypted: i=1; AL+hErErUHQY0p+a/3pm+G0lkSE4M0l8ReVNzn878TZ7CXnQkztcpidOM3iDGGnvgdhtjtPPAiDj8fvpIksW3bhLdPbB@lists.infradead.org
X-Gm-Message-State: APuU4Z8D02GzF/cN7G4YSqFTctRGGgGVeA98gRMeYCaWPERyYUFtIWmE
	9s2iNoKON2YqptBULT1p6MCCy0F7phodJ+NeLH5KGloT9VLOQn2OJG0hY7yCIu2GmtkRRUdTrMS
	RJUwxhv9dKVn/8NR4DgQuERNzfMokVJpmyXK6fSA9yzbm2ZvJZjtc1zOXWWt8pKWPq61EMsyaww
	o4
X-Gm-Gg: AZFdTZelRy6pMT95osP/44K9KSMYtWDvQiXYEgXkd04jlUplh31aAGD3zpxD92BDRy7
	asr5mmq27NtcPzDzgBml/hdEtBbgpmcFVE1PXyIPj0gj8QMm9s05WKcz/OvKAToj8xQsAJzyFe+
	252v9QNPuBhrH7TlKeLDOAqfLav2YM4PYZMWtk5J/HIs4es7Wm94O+FvMz2r6LbvKUF1nlqpGKg
	vHICrVShRiMwyehaLmPKHkpBr8RydSxaRxallk+bKR/nQ4kngUBvOhpy44EBsDvJaYwit6AoEpm
	RgzMPK29H/hlCKhK6i6mAlH8IvyEuPyhlcZBchMnaEURfomIJw7iDlIjyNNxBCKOtcx1AHdbD3l
	6iHHVtin2xO3LjonaT4oDx0c+qpg4ING9/5sZw/ahA5Xpb6GFnSQE/2VuXe2LFf5pbNVV3MTOYs
	5Gh4YjvG5iW1bg/R3ZWB4bsEvgaRN+BnYIaPSK93+2NO4=
X-Received: by 2002:a05:600c:8719:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bc0ed3bc1fmr60729155e9.7.1796826234897;
        Wed, 09 Dec 2026 06:23:54 -0800 (PST)
X-Received: by 2002:a05:600c:8719:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bc0ed3bc1fmr60728675e9.7.1796826234475;
        Wed, 09 Dec 2026 06:23:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0edc1e66sm29097895e9.1.2026.12.09.06.23.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:23:54 -0800 (PST)
Message-ID: <2cfb1cef-8e78-4147-8fea-6618a4eb758b@redhat.com>
Date: Wed, 9 Dec 2026 15:23:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3] net: sparx5/lan969x: remove MDB entries on last
 bridge leave
From: Paolo Abeni <pabeni@redhat.com>
To: Daniel Machon <daniel.machon@microchip.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Steen Hegelund <Steen.Hegelund@microchip.com>, UNGLinuxDriver@microchip.com,
 Casper Andersson <casper.casan@gmail.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Haoxiang Li <haoxiang_li2024@163.com>
References: <20261203-sparx5-mdb-bridge-leave-v3-1-835c752ef628@microchip.com>
 <9e9fb1b2-0b0b-4c06-93ab-5acc2a26dbfa@redhat.com>
In-Reply-To: <9e9fb1b2-0b0b-4c06-93ab-5acc2a26dbfa@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9UxPhLMCpfQWLIG6Q34HN5J57dfNHdop09je6EL92lI_1796826235
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062358_539291_34D774CF 
X-CRM114-Status: GOOD (  16.19  )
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

On 12/9/26 15:22, Paolo Abeni wrote:
> On 12/3/26 15:11, Daniel Machon wrote:
>> sparx5_port_bridge_leave() clears hw_bridge_dev when the last port
>> leaves the bridge. The bridge deletes the permanent MDB entries of a
>> port only after the port has left it, in br_multicast_del_port(), and
>> the deletes reach the driver from the switchdev deferred work.
>>
>> Before this patch, sparx5_handle_port_mdb_del() then calls
>> br_vlan_enabled() on the NULL hw_bridge_dev, so deleting a bridge with a
>> permanent MDB entry on one of its ports crashes the kernel:
>>
>>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000c10
>>   Workqueue: events switchdev_deferred_process_work
>>   pc : br_vlan_enabled+0x0/0xc
>>
>> Remove all MDB entries when the last port leaves the bridge, before
>> hw_bridge_dev is cleared, and ignore MDB adds and deletes while no
>> bridge is offloaded. Disable the CPU copy of a host group before its
>> PGID is freed, as sparx5_pgid_alloc_mcast() does not reset it for the
>> next group.
>>
>> The flush also removes the host groups, which the bridge keeps. Have the
>> bridge replay its MDB when a port joins, so they are offloaded again,
>> and ignore replayed objects of other ports. Flush again if the first
>> port fails to join, as the bridge does not undo a partial replay. As
>> the replay calls the blocking notifier block directly, set it up before
>> a port can join.
>>
>> Found by an internal test. Reproduced on a lan9698 EV board by deleting
>> a bridge with a permanent group on a single port:
>>
>>    ip link add br0 type bridge
>>    ip link set <port> master br0
>>    ip link set br0 up
>>    ip link set <port> up
>>    bridge mdb add dev br0 port <port> grp 239.1.1.1 permanent
>>    ip link del br0
>>
>> Fixes: 3bacfccdcb2d ("net: sparx5: Add mdb handlers")
>> Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
>> ---
>> This is fine to take through net-next instead, if preferred.
> 
> It's preferred :) Reason for such choice: broken from day-1, very
> late in the cycle, reasonably rare corner-case, relatively invasive
> patch.
... with one caveat: does not apply cleanly: please rebase and repost
(for net-next)

/P

