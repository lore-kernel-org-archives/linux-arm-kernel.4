Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89B0606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cir338DE;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=LqaJE2o7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:To:From:CC:Message-ID:Date:Content-Type:Content-Transfer-Encoding:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7mxPhhWoAKod0eXnj9UCMiv0M8JnGJ+JOujR2PyYaco=; b=cir338DEVN8+tv
	Yd+0LMhMWexF015H6S5nI5vEh/3suhaPLul2yrWZMVRX5/iUG9QDc1h+FYzJaOTSZvvlhMsmd8alM
	z/qYa3Qos9h+lKMf7mMohyaPhtcZVIt+GoXMpWqNUqrGIRarUVpOSCQu7oeeNEA9lLzrp1MANLV+9
	MadgmoyJwJhYrJJrRnFv8TsS0dnyO9fPYE8LfKdlu6MlUGxGd/REDgI8F+3lwxFFvb+5ms4dgnrTo
	OUIl4vHcUrWVbfBql9V9o/A9iwVv8rcsooGv74uGjwQ0NUmJCZo2AXb9PgFrYysqxHqFtxn7RLxLt
	v/UlMNUibw/xL21nTv3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5iA-00000007aG2-28fL;
	Mon, 14 Dec 2026 13:03:26 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5i4-00000007aCn-42p1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:03:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797253400; x=1828789400;
  h=mime-version:content-transfer-encoding:date:message-id:
   cc:from:to:subject:references:in-reply-to;
  bh=3+e61I/9Kdvo23NG5S0bZILw6qft4I2JFjcP+is2ccQ=;
  b=LqaJE2o7kYs6Nu0eGR7pAVh1rGa1XNte1nOUD+V0VEKkgJcxLM2lmZtQ
   tA2F8m8LQlOtwfYcL1zuWU3vZ1ghJ3zsDBZ79dhk644bHNIEQ+r2YU9BE
   MN+Fd53rvfpWgVnvLMcDkLxgAIsm/Ka69DvifuSStVvi01uAwpzJKT4qX
   X15EDqpFZHiSKUcidsxqNKXNOLmj/kim1ofvLvvGrsXYY9dfSAMWeq6q2
   Ts8cQ38aVyRu5EWp3Z3BGHUbRrKl3rJ2yfS7BkKMH4EN2SNtomnguiZff
   R0s9sinY5pT+CcatQshQ8crlmlDqX/iOHy4rneSzZxk6cV2oyNPzOp6DP
   w==;
X-CSE-ConnectionGUID: JKeKF8y3SLWUX+qU8c666g==
X-CSE-MsgGUID: kjGI46TgTQCNzLbdns99ow==
X-IronPort-AV: E=Sophos;i="6.29,100,1794898800"; 
   d="scan'208";a="78873278"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 06:03:19 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 14 Dec 2026 06:03:18 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Mon, 14 Dec 2026 06:03:18 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 14 Dec 2026 14:03:17 +0100
Message-ID: <DNKH5OI56JDW.DK124I73VOBG@microchip.com>
CC: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Horatiu Vultur
	<horatiu.vultur@microchip.com>, <linux-arm-kernel@lists.infradead.org>,
	<netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: Matthieu Baerts <matttbe@kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Subject: Re: [PATCH net-next v2 03/10] net: microchip: vcap: index rule ids
 with an xarray
X-Mailer: aerc 0.21.0
References: <20261210-sparx5-l3-fib-tracking-v2-0-a267d9b3606a@microchip.com> <20261210-sparx5-l3-fib-tracking-v2-3-a267d9b3606a@microchip.com> <6bccea72-6f2e-4f98-a495-b73ca804775a@kernel.org>
In-Reply-To: <6bccea72-6f2e-4f98-a495-b73ca804775a@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_050321_239809_9FFB998E 
X-CRM114-Status: GOOD (  19.23  )
X-Spam-Score: -6.0 (------)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 11:21 AM CET, Matthieu Baerts wrote:
> Hi Jens,
>
> On 10/12/2026 15:00, Jens Emil Schulz =C3=98stergaard wrote:
>> vcap_alloc_rule() picks a rule id by probing ids from 1 and walking the
>> rule lists of every VCAP instance for each probe, so one allocation is
>> quadratic in the number of installed rules. Every lookup by id walks the
>> same lists.
>>=20
>> The id is picked in one vcap lock section and the rule is put on its lis=
t
>> in another, in vcap_add_rule(). Only listed rules are checked, so two
>> allocations in between get the same id. All current callers hold RTNL, s=
o
>> this does not happen today. The sparx5 LPM rules that follow are
>> allocated from a workqueue without RTNL.
>>=20
>> Keep the rule ids in an xarray in struct vcap_control. vcap_alloc_rule()
>> reserves the id with xa_alloc(), or xa_insert() for an id given by the
>> caller, and the slot holds the caller's rule as a tagged pointer.
>> vcap_insert_rule() stores the installed copy in the slot, and lookups
>> skip tagged entries, so they only find installed rules. The API copies
>> rules, so the caller's rule, the installed copy and decoded copies share
>> an id. vcap_free_rule() releases the slot with xa_cmpxchg(), only when i=
t
>> frees the rule that the slot holds.
>>=20
>> xa_alloc() returns the lowest free id, so the assigned ids are unchanged=
.
>> They are capped at INT_MAX, as vcap_lookup_rule_by_cookie() returns an i=
d
>> as an int. An id given by the caller that is in use now fails with
>> -EEXIST instead of -EINVAL.
>>=20
>> Add a kunit test of the id lifecycle.
>
> (...)
>
>> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c b/driv=
ers/net/ethernet/microchip/vcap/vcap_api_kunit.c
>> index 675289001a00..4e833577ddee 100644
>> --- a/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
>> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c
>> @@ -234,6 +234,7 @@ static void vcap_test_api_init(struct vcap_admin *ad=
min)
>>  	/* Initialize the shared objects */
>>  	INIT_LIST_HEAD(&test_vctrl.list);
>>  	mutex_init(&test_vctrl.lock);
>> +	xa_init_flags(&test_vctrl.rules, XA_FLAGS_ALLOC1);
>>  	INIT_LIST_HEAD(&admin->list);
>>  	INIT_LIST_HEAD(&admin->rules);
>>  	INIT_LIST_HEAD(&admin->enabled);
>> @@ -1690,6 +1691,64 @@ static void vcap_api_rule_insert_reverse_order_te=
st(struct kunit *test)
>>  	vcap_del_rule(&test_vctrl, &test_netdev, 200);
>>  }
>> =20
>> +static void vcap_api_rule_id_test(struct kunit *test)
>> +{
>> +	static u32 keydata[32] =3D {};
>> +	static u32 mskdata[32] =3D {};
>> +	static u32 actdata[32] =3D {};
>> +
>> +	struct vcap_admin admin =3D {
>> +		.vtype =3D VCAP_TYPE_IS0,
>> +		.first_cid =3D 10000,
>> +		.last_cid =3D 19999,
>> +		.lookups =3D 4,
>> +		.last_valid_addr =3D 3071,
>> +		.first_valid_addr =3D 0,
>> +		.last_used_addr =3D 3072,
>> +		.cache =3D {
>> +			.keystream =3D keydata,
>> +			.maskstream =3D mskdata,
>> +			.actionstream =3D actdata,
>> +		},
>> +	};
>> +	struct vcap_rule *rule, *copy;
>> +
>> +	vcap_test_api_init(&admin);
>> +
>> +	rule =3D vcap_alloc_rule(&test_vctrl, &test_netdev, 10000, VCAP_USER_Q=
OS,
>> +			       10, 100);
>> +	KUNIT_ASSERT_FALSE(test, IS_ERR(rule));
>> +	KUNIT_EXPECT_NULL(test, vcap_rule_load(&test_vctrl, 100));
>> +	KUNIT_EXPECT_EQ(test, -ENOENT,
>> +			PTR_ERR(vcap_get_rule(&test_vctrl, 100)));
>> +	KUNIT_EXPECT_EQ(test, -EEXIST,
>> +			PTR_ERR(vcap_alloc_rule(&test_vctrl, &test_netdev,
>> +						10000, VCAP_USER_QOS, 10,
>> +						100)));
>
> Coccicheck is complaining about the PTR_ERR comparisons:
>
>   drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c:1723:3-10: WARNING=
: Consider using %pe to print PTR_ERR()
>   drivers/net/ethernet/microchip/vcap/vcap_api_kunit.c:1725:3-10: WARNING=
: Consider using %pe to print PTR_ERR()
>
> https://netdev-ctrl.bots.linux.dev/build/cocci/results/948949/
>
> Is it possible to avoid that (using a temp variable?), please?

Yes, in v3 the result of PTR_ERR() goes to a local variable
first, and KUNIT_EXPECT_EQ() compares that. ptr_err_to_pe.cocci reports
nothing for the series after the change.

>
> I think it would be cleaner than adding exceptions just for that.
>
> pw-bot: cr
>
> Cheers,
> Matt

Thanks,
Emil

